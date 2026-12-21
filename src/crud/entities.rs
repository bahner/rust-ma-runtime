use anyhow::{anyhow, Context, Result};
use ciborium::Value as CborValue;
use std::collections::BTreeMap;
use std::sync::Arc;
use tokio::sync::Semaphore;
use tracing::info;

use crate::acl::check_full;
use crate::entity::{EntityNode, IpldLink};

use super::helpers::{
    cidv1_ref, load_manifest, runtime_config_snapshot, send_crud_data_cbor, send_crud_error,
    send_crud_i18n_error, send_crud_i18n_errorf, send_crud_ok, send_crud_ok_cid,
    send_crud_reply_cbor, spawn_entity_reload, with_manifest_crud, EntityReloadCtx,
};
use super::CrudHandlerCtx;

async fn reload_shutdown_timeout(ctx: &CrudHandlerCtx) -> std::time::Duration {
    let cfg = ctx.shared_config.read().await;
    super::config::wasm_reload_shutdown_timeout(&cfg)
}

/// Wait until the plugin outbox channel is empty (all queued envelopes have
/// been dequeued and therefore sender-validated by the event loop). Bounded so
/// a wedged event loop cannot make CRUD deletion hang forever.
async fn wait_for_envelope_drain(
    tx: &tokio::sync::mpsc::Sender<(String, crate::entity::SendEnvelope)>,
    timeout: std::time::Duration,
) {
    let deadline = tokio::time::Instant::now() + timeout;
    while tx.capacity() < tx.max_capacity() && tokio::time::Instant::now() < deadline {
        tokio::time::sleep(std::time::Duration::from_millis(10)).await;
    }
    if tx.capacity() < tx.max_capacity() {
        tracing::warn!(
            queued = tx.max_capacity() - tx.capacity(),
            "entity deletion: plugin outbox still had queued envelopes after drain wait"
        );
    }
}

/// Build a reload context gated to a single concurrent reload, for CRUD paths
/// that reload exactly one entity (as opposed to a kind-wide overlay reload).
fn single_entity_reload_ctx(
    ctx: &CrudHandlerCtx,
    runtime_config: BTreeMap<String, String>,
    reload_shutdown_timeout: std::time::Duration,
) -> EntityReloadCtx {
    EntityReloadCtx {
        kind_registry: ctx.kind_registry.clone(),
        stats: ctx.stats.clone(),
        kubo_rpc_url: Arc::clone(&ctx.kubo_rpc_url),
        our_did: Arc::clone(&ctx.our_did),
        envelope_tx: ctx.envelope_tx.clone(),
        entity_registry: ctx.entity_registry.clone(),
        manifest_writer: ctx.manifest_writer.clone(),
        runtime_config,
        reload_shutdown_timeout,
        reload_gate: Arc::new(Semaphore::new(1)),
        signing_key: Arc::clone(&ctx.signing_key),
        resolver: Arc::clone(&ctx.resolver),
    }
}

// ── Management capability helpers ─────────────────────────────────────────────

async fn check_entity_management_cap(
    message: &ma_core::Message,
    ctx: &CrudHandlerCtx,
    caps: &[&str],
) -> Result<()> {
    // Snapshot and drop the read guard before the async check_full call.
    // Holding the guard across an await would block any concurrent write
    // to root_acl (e.g. :acl: update) until the check completes.
    let acl = ctx.root_acl.read().await.clone();
    check_full(&acl, &message.from, caps, |key| {
        let name = key.strip_prefix('+').unwrap_or(key).to_string();
        async move {
            Ok(ctx
                .group_cache
                .read()
                .await
                .get(&name)
                .cloned()
                .unwrap_or_default())
        }
    })
    .await
    .with_context(|| {
        format!(
            "entity management denied for {}: requires {:?}",
            message.from, caps
        )
    })
}

// ── Entities handler ─────────────────────────────────────────────────────────

pub(super) async fn handle_entities_ns(
    message: &ma_core::Message,
    rest: &[String],
    tail: Option<&str>,
    args: Vec<CborValue>,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    match rest.len() {
        0 => match (tail, args.as_slice()) {
            (None, []) => {
                info!("{}", crate::i18n::t("root-list-entities"));
                let names: Vec<String> = ctx.entity_registry.read().await.keys().cloned().collect();
                send_crud_data_cbor(message, reply_type, ctx, &names).await
            }
            (Some(""), _) => {
                send_crud_i18n_error(message, reply_type, ctx, "refuse-delete-root").await
            }
            _ => Err(anyhow!("unknown entities operation")),
        },
        1 => handle_single_entity(message, &rest[0], tail, args, reply_type, ctx).await,
        2.. => {
            handle_entity_field(message, &rest[0], &rest[1..], tail, args, reply_type, ctx).await
        }
    }
}

async fn handle_single_entity(
    message: &ma_core::Message,
    name: &String,
    tail: Option<&str>,
    args: Vec<CborValue>,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    match (tail, args.as_slice()) {
        (None, []) => handle_entity_get(message, name, reply_type, ctx).await,
        (Some(""), []) => handle_entity_delete(message, name, reply_type, ctx).await,
        (Some(""), [CborValue::Text(raw)]) => {
            handle_entity_upsert(message, name, raw, reply_type, ctx).await
        }
        _ => Err(anyhow!("unknown entities.{name} operation")),
    }
}

async fn handle_entity_get(
    message: &ma_core::Message,
    name: &str,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    let manifest = load_manifest(ctx).await?;
    let Some(link) = manifest.entities.get(name) else {
        return send_crud_error(message, reply_type, ctx, "entity-not-found").await;
    };
    let entity: EntityNode = crate::kubo::dag_get(&ctx.kubo_rpc_url, &link.cid).await?;
    send_crud_data_cbor(message, reply_type, ctx, &entity).await
}

async fn handle_entity_delete(
    message: &ma_core::Message,
    name: &str,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    // Delete entity — requires `delete` + `entities` in root ACL.
    check_entity_management_cap(message, ctx, &["delete", "entities"]).await?;
    let manifest = load_manifest(ctx).await?;
    if !manifest.entities.contains_key(name) {
        return send_crud_error(message, reply_type, ctx, "entity-not-found").await;
    }
    let entity = ctx.entity_registry.read().await.get(name).cloned();
    if let Some(entity) = entity {
        // Run the entity's :shutdown hook while its routing prefix is still
        // registered so virtual-member departures can be attributed and
        // delivered before the host disappears.
        if let Err(err) = entity
            .shutdown_for_delete(std::time::Duration::from_secs(5))
            .await
        {
            tracing::warn!(
                name = %name,
                error = %format!("{err:#}"),
                "entity shutdown signal failed before delete; continuing"
            );
        }
        entity.terminate_worker();
        wait_for_envelope_drain(&ctx.envelope_tx, std::time::Duration::from_secs(2)).await;
        ctx.entity_registry.write().await.remove(name);
    }
    let new_root = with_manifest_crud(ctx, |m| {
        m.entities.remove(name);
        Ok(())
    })
    .await?;
    info!(name = %name, cid = %new_root, "{}", crate::i18n::t("entity-deleted"));
    send_crud_ok(message, reply_type, ctx).await
}

/// Resolve the kind node needed to evaluate an upserted entity's genesis
/// rule, preferring the hydrated in-memory kind registry with a
/// manifest/IPFS fallback for stale or externally-mutated roots.
async fn resolve_kind_node_for_upsert(
    ctx: &CrudHandlerCtx,
    entity_kind: &str,
) -> Result<Option<crate::entity::KindNode>> {
    let cached_kind = ctx.kind_registry.read().await.get(entity_kind).cloned();
    if let Some(k) = cached_kind {
        return Ok(Some(k.as_ref().clone()));
    }

    let manifest = load_manifest(ctx).await?;
    let Some(link) = manifest.kinds.get_protocol(entity_kind) else {
        return Ok(None);
    };
    let raw_kind: crate::entity::KindNode = crate::kubo::dag_get(&ctx.kubo_rpc_url, &link.cid)
        .await
        .with_context(|| format!("fetching kind node for '{entity_kind}'"))?;
    let resolved = if raw_kind.extends.is_some() {
        crate::entity::resolve_kind_extends(&ctx.kubo_rpc_url, &manifest, raw_kind).await?
    } else {
        raw_kind
    };
    Ok(Some(resolved))
}

async fn handle_entity_upsert(
    message: &ma_core::Message,
    name: &str,
    raw: &str,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    // Upsert entity — caller needs the entity's `kind` as a capability in root ACL.
    // The kind is read from the EntityNode itself; no separate state required.
    if name.chars().any(char::is_control) {
        return send_crud_i18n_error(message, reply_type, ctx, "entity-name-invalid").await;
    }
    if crate::entity::RESERVED_ENTITY_NAMES.contains(&name) {
        return send_crud_i18n_errorf(
            message,
            reply_type,
            ctx,
            "reserved-entity-name",
            &[("name", name)],
        )
        .await;
    }
    let Some(cid) = cidv1_ref(raw) else {
        return send_crud_i18n_error(message, reply_type, ctx, "cidv1-required").await;
    };
    let cid = cid.as_str();
    let mut entity_node: EntityNode = crate::kubo::dag_get(&ctx.kubo_rpc_url, cid)
        .await
        .with_context(|| format!("fetching entity node from {cid}"))?;
    // ACL gate: caller must hold the entity's kind protocol ID as a capability.
    check_entity_management_cap(message, ctx, &[entity_node.kind.as_str()]).await?;
    let kind_node = resolve_kind_node_for_upsert(ctx, entity_node.kind.as_str()).await?;
    let routing = match &kind_node {
        Some(kind_node) => crate::entity::routing_prefix_for(kind_node, &entity_node),
        None => crate::entity::routing_prefix_from_attributes(&entity_node.attributes),
    };
    if let Err(error) = routing {
        tracing::warn!(
            name = %name,
            error = %error,
            "{}",
            crate::i18n::t("routing-prefix-invalid")
        );
        return send_crud_i18n_error(message, reply_type, ctx, "routing-prefix-invalid").await;
    }
    if let Err(error) = crate::entity::allowed_hosts_from_attributes(&entity_node.attributes) {
        return send_crud_error(
            message,
            reply_type,
            ctx,
            &format!("allowed-hosts-invalid: {error}"),
        )
        .await;
    }

    // Genesis rule (hardcoded, cross-cutting — see
    // `entity::is_genesis_entity`'s doc comment): entity-level
    // `attributes.genesis` overrides the kind's own, merged at
    // read time. Either way it's true, only owners may create the
    // instance, and it always gets `parent: None`, regardless of
    // what the caller's published EntityNode requested.
    if let Some(kind_node) = &kind_node {
        if crate::entity::is_genesis_entity(kind_node, &entity_node) {
            let owners = ctx.stats.read().await.owners.clone();
            if !crate::acl::is_owner(&owners, &message.from) {
                return send_crud_i18n_error(message, reply_type, ctx, "genesis-kind-owner-only")
                    .await;
            }
            entity_node.parent = None;
        }
    }

    with_manifest_crud(ctx, |m| {
        m.entities.insert(name.to_string(), IpldLink::new(cid));
        Ok(())
    })
    .await?;
    let runtime_config = runtime_config_snapshot(ctx).await?;
    let reload_shutdown_timeout = reload_shutdown_timeout(ctx).await;
    spawn_entity_reload(
        name.to_string(),
        entity_node,
        single_entity_reload_ctx(ctx, runtime_config, reload_shutdown_timeout),
    );
    info!(name = %name, cid = %cid, "{}", crate::i18n::t("entity-created"));
    send_crud_ok_cid(message, reply_type, ctx, cid).await
}

// ── Entity field helpers ───────────────────────────────────────────────────────

pub(super) async fn fetch_entity_node(ctx: &CrudHandlerCtx, name: &str) -> Result<EntityNode> {
    let manifest = load_manifest(ctx).await?;
    let link = manifest
        .entities
        .get(name)
        .ok_or_else(|| anyhow!("entity not found: {name}"))?;
    crate::kubo::dag_get(&ctx.kubo_rpc_url, &link.cid)
        .await
        .with_context(|| format!("fetching entity {name} from {}", link.cid))
}

pub(super) async fn update_entity_node(
    ctx: &CrudHandlerCtx,
    name: &str,
    entity: &EntityNode,
) -> Result<String> {
    let entity_cid = crate::kubo::dag_put(&ctx.kubo_rpc_url, entity)
        .await
        .with_context(|| format!("publishing updated entity {name}"))?;
    with_manifest_crud(ctx, |m| {
        m.entities
            .insert(name.to_string(), IpldLink::new(&entity_cid));
        Ok(())
    })
    .await?;
    Ok(entity_cid)
}

async fn handle_entity_field(
    message: &ma_core::Message,
    name: &String,
    field_path: &[String],
    tail: Option<&str>,
    args: Vec<CborValue>,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    let Some((field, sub_path)) = field_path.split_first() else {
        return Err(anyhow!("empty field path in entity.{name}"));
    };

    // Generic GET — works for any leaf field without field-specific code.
    if tail.is_none() && args.is_empty() && sub_path.is_empty() {
        let entity = fetch_entity_node(ctx, name).await?;
        let mut entity_cbor = Vec::new();
        ciborium::ser::into_writer(&entity, &mut entity_cbor)
            .context("serializing entity for field GET")?;
        let cbor_map: CborValue = ciborium::de::from_reader(entity_cbor.as_slice())
            .context("re-parsing entity CBOR map")?;
        if let CborValue::Map(entries) = cbor_map {
            if let Some((_, value)) = entries
                .into_iter()
                .find(|(k, _)| matches!(k, CborValue::Text(s) if s == field))
            {
                return send_crud_data_cbor(message, reply_type, ctx, &value).await;
            }
        }
        return Err(anyhow!("field '{field}' not found in entity '{name}'"));
    }

    match field.as_str() {
        "acl" => {
            handle_entity_acl_field(message, name, sub_path, tail, args, reply_type, ctx).await
        }
        _ => Err(anyhow!("unknown entity field '{field}' in entity.{name}")),
    }
}

async fn handle_entity_acl_field(
    message: &ma_core::Message,
    name: &String,
    sub_path: &[String],
    tail: Option<&str>,
    args: Vec<CborValue>,
    reply_type: &str,
    ctx: &CrudHandlerCtx,
) -> Result<()> {
    // Handle entity ACL field via CRUD (e.g. `@runtime/entities/scheduler/acl`).
    // Remote notation: `@runtime/entities/<name>/acl: <acl-name>`
    // GET: `@runtime/entities/<name>/acl`
    // SET: `@runtime/entities/<name>/acl: <acl-name>`
    // DELETE: `@runtime/entities/<name>/acl:`

    if !sub_path.is_empty() {
        return Err(anyhow!(
            "entity field 'acl' sub-path '{}' not yet implemented",
            sub_path.join(".")
        ));
    }
    match (tail, args.as_slice()) {
        (None, []) => {
            let entity = fetch_entity_node(ctx, name).await?;
            send_crud_reply_cbor(message, reply_type, ctx, &CborValue::Text(entity.acl)).await
        }
        (Some(""), [CborValue::Text(acl_name)]) => {
            let manifest = load_manifest(ctx).await?;
            if !manifest.acls.contains_key(acl_name) {
                let available: Vec<&String> = manifest.acls.keys().collect();
                return Err(anyhow!(
                    "ACL name '{acl_name}' not found in manifest; available: {available:?}"
                ));
            }
            let mut entity = fetch_entity_node(ctx, name).await?;
            entity.acl = acl_name.clone();
            let entity_cid = update_entity_node(ctx, name, &entity).await?;
            let runtime_config = runtime_config_snapshot(ctx).await?;
            let reload_shutdown_timeout = reload_shutdown_timeout(ctx).await;
            spawn_entity_reload(
                name.clone(),
                entity.clone(),
                single_entity_reload_ctx(ctx, runtime_config, reload_shutdown_timeout),
            );
            info!(name = %name, acl_name = %acl_name, entity_cid = %entity_cid, "entity ACL name set");
            send_crud_ok_cid(message, reply_type, ctx, &entity_cid).await
        }
        (Some(""), []) => {
            let mut entity = fetch_entity_node(ctx, name).await?;
            entity.acl = String::new();
            let entity_cid = update_entity_node(ctx, name, &entity).await?;
            let runtime_config = runtime_config_snapshot(ctx).await?;
            let reload_shutdown_timeout = reload_shutdown_timeout(ctx).await;
            spawn_entity_reload(
                name.clone(),
                entity.clone(),
                single_entity_reload_ctx(ctx, runtime_config, reload_shutdown_timeout),
            );
            info!(name = %name, entity_cid = %entity_cid, "entity ACL cleared");
            send_crud_ok_cid(message, reply_type, ctx, &entity_cid).await
        }
        _ => Err(anyhow!("unknown entities.{name}.acl operation")),
    }
}

#[cfg(test)]
mod tests {
    use std::collections::BTreeMap;
    use std::sync::Arc;
    use std::time::Duration;

    use ciborium::Value as CborValue;
    use noyalib::compat::serde_yaml;
    use tokio::sync::RwLock;

    use super::handle_entity_acl_field;
    use crate::acl::{new_acl_cache, new_group_cache, new_shared_acl, AclMap};
    use crate::entity::SendEnvelope;
    use crate::entity::{
        new_kind_registry, EntityNode, Evaluator, IpldLink, KindNode, RuntimeManifest,
    };
    use crate::manifest::ManifestWriter;
    use crate::plugin::{new_entity_registry, EntityPlugin};
    use crate::status::Stats;
    use crate::testkubo::MockKubo;

    const GOOD_WAT: &str = r#"
        (module
          (func $ok (result i32) (i32.const 0))
          (export "on_signal" (func $ok))
          (export "on_message" (func $ok)))
    "#;

    fn kind_node(wasm_cid: &str) -> KindNode {
        let mut attributes = BTreeMap::new();
        attributes.insert("stateful".to_string(), serde_json::Value::Bool(true));
        attributes.insert("wasi".to_string(), serde_json::Value::Bool(false));
        KindNode {
            protocol: "/ma/test/0.0.1".to_string(),
            cid: Some(IpldLink::new(wasm_cid)),
            kind_type: Evaluator::Extism,
            behaviour: None,
            behaviour_chain: Vec::new(),
            host_functions: vec![],
            attributes,
            extends: None,
        }
    }

    fn entity_node(acl: &str) -> EntityNode {
        EntityNode {
            kind: "/ma/test/0.0.1".to_string(),
            behaviour: None,
            acl: acl.to_string(),
            state: None,
            parent: None,
            label: None,
            attributes: BTreeMap::new(),
            init: None,
            initialised: false,
            reload_error: None,
        }
    }

    fn test_config(kubo_rpc_url: &str) -> ma_core::Config {
        ma_core::Config {
            slug: "ma".to_string(),
            log_level: "info".to_string(),
            log_level_stdout: "info".to_string(),
            did_resolver_positive_ttl_secs: 0,
            did_resolver_negative_ttl_secs: 0,
            log_file: None,
            kubo_rpc_url: kubo_rpc_url.to_string(),
            kubo_key_alias: "ma".to_string(),
            pin_remote: false,
            pin_remote_service: None,
            pin_remote_name: None,
            pin_overwrite: true,
            secret_bundle: None,
            secret_bundle_passphrase: None,
            config_path: None,
            extra: serde_yaml::Mapping::new(),
        }
    }

    async fn wait_for_entity_acl(
        entity_registry: &crate::plugin::EntityRegistry,
        fragment: &str,
        expected_acl: &str,
    ) {
        let deadline = tokio::time::Instant::now() + Duration::from_secs(10);
        loop {
            let plugin = entity_registry.read().await.get(fragment).cloned();
            if let Some(plugin) = plugin {
                if plugin.acl == expected_acl {
                    return;
                }
            }
            assert!(
                tokio::time::Instant::now() < deadline,
                "timed out waiting for entity ACL '{expected_acl}'"
            );
            tokio::time::sleep(Duration::from_millis(10)).await;
        }
    }

    /// Shared scaffolding for the ACL-reload tests below: a mock Kubo, a
    /// running `room` entity plugin with ACL `"open"`, and a
    /// `CrudHandlerCtx` wired to it. `extra_acls` are additional named ACLs
    /// (beyond `"open"`) published into the manifest before the root CID is
    /// computed, so `handle_entity_acl_field` can resolve them.
    struct AclReloadFixture {
        ctx: super::CrudHandlerCtx,
        entity_registry: crate::plugin::EntityRegistry,
        stats: Arc<RwLock<Stats>>,
        kubo: MockKubo,
        sender_did: ma_core::Did,
        sender_signing: ma_core::SigningKey,
        runtime_did: ma_core::Did,
    }

    /// Publishes the `open` ACL (plus any `extra_acls`) and a `room` entity
    /// into a fresh manifest, returning the entity's kind and the new root
    /// CID.
    async fn seed_manifest(kubo: &MockKubo, extra_acls: &[&str]) -> (KindNode, String) {
        let wasm_cid = kubo.add_bytes(wat::parse_str(GOOD_WAT).unwrap()).await;
        let kind = kind_node(&wasm_cid);

        let open_acl_cid = crate::kubo::dag_put(kubo.url(), &AclMap::new())
            .await
            .unwrap();
        let mut manifest = RuntimeManifest::default();
        manifest
            .acls
            .insert("open".to_string(), IpldLink::new(open_acl_cid));
        for name in extra_acls {
            let acl_cid = crate::kubo::dag_put(kubo.url(), &AclMap::new())
                .await
                .unwrap();
            manifest
                .acls
                .insert((*name).to_string(), IpldLink::new(acl_cid));
        }
        let entity_cid = crate::kubo::dag_put(kubo.url(), &entity_node("open"))
            .await
            .unwrap();
        manifest
            .entities
            .insert("room".to_string(), IpldLink::new(entity_cid));
        let root_cid = crate::kubo::dag_put(kubo.url(), &manifest).await.unwrap();
        (kind, root_cid)
    }

    /// A runtime + sender DID/signing-key pair for the ACL-reload tests.
    struct TestIdentities {
        runtime_did: ma_core::Did,
        runtime_signing: ma_core::SigningKey,
        sender_did: ma_core::Did,
        sender_signing: ma_core::SigningKey,
    }

    fn test_identities() -> TestIdentities {
        let runtime_ipns = ma_core::ipns_from_secret([1; 32]).unwrap();
        let sender_ipns = ma_core::ipns_from_secret([2; 32]).unwrap();
        let runtime_did = ma_core::Did::new_url(&runtime_ipns, None::<String>).unwrap();
        let runtime_signing = ma_core::SigningKey::generate(
            ma_core::Did::new_url(&runtime_ipns, Some("sign")).unwrap(),
        )
        .unwrap();
        let sender_did = ma_core::Did::new_url(&sender_ipns, None::<String>).unwrap();
        let sender_signing = ma_core::SigningKey::generate(
            ma_core::Did::new_url(&sender_ipns, Some("sign")).unwrap(),
        )
        .unwrap();
        TestIdentities {
            runtime_did,
            runtime_signing,
            sender_did,
            sender_signing,
        }
    }

    /// Loads the `room` plugin (ACL `"open"`) into `entity_registry` and
    /// returns the envelope sender it was wired up with.
    async fn spawn_room_plugin(
        kubo: &MockKubo,
        kind: &KindNode,
        runtime_base_id: &str,
        entity_registry: &crate::plugin::EntityRegistry,
        signing_key: Arc<ma_core::SigningKey>,
        resolver: Arc<crate::doccache::RuntimeDidResolver>,
    ) -> tokio::sync::mpsc::Sender<(String, SendEnvelope)> {
        let (envelope_tx, _envelope_rx) = tokio::sync::mpsc::channel::<(String, SendEnvelope)>(16);
        let (plugin, _) = EntityPlugin::load(crate::plugin::LoadArgs {
            fragment: "room".to_string(),
            node: &entity_node("open"),
            kind_node: kind,
            our_did: runtime_base_id,
            kubo_url: kubo.url(),
            envelope_tx: envelope_tx.clone(),
            entity_registry: entity_registry.clone(),
            iroh_node_id: "",
            started_at: 0,
            runtime_config: BTreeMap::new(),
            init_payload: None,
            signing_key,
            resolver,
        })
        .await
        .unwrap();
        entity_registry
            .write()
            .await
            .insert("room".to_string(), Arc::new(plugin));
        assert_eq!(
            entity_registry.read().await.get("room").unwrap().acl,
            "open"
        );
        envelope_tx
    }

    impl AclReloadFixture {
        async fn build(extra_acls: &[&str]) -> Self {
            let kubo = MockKubo::start().await;
            let (kind, root_cid) = seed_manifest(&kubo, extra_acls).await;

            let stats = Arc::new(RwLock::new(Stats {
                root_cid: Some(root_cid.clone()),
                ..Default::default()
            }));
            let manifest_writer =
                ManifestWriter::new(root_cid, kubo.url().to_string(), stats.clone());

            let kind_registry = new_kind_registry();
            kind_registry
                .write()
                .await
                .insert(kind.protocol.clone(), Arc::new(kind.clone()));
            let entity_registry = new_entity_registry();

            let ids = test_identities();
            let resolver = Arc::new(crate::doccache::RuntimeDidResolver::from_resolver(
                Arc::new(ma_core::KuboDidResolver::new("http://127.0.0.1:9")),
            ));
            let envelope_tx = spawn_room_plugin(
                &kubo,
                &kind,
                &ids.runtime_did.base_id(),
                &entity_registry,
                Arc::new(ids.runtime_signing.clone()),
                Arc::clone(&resolver),
            )
            .await;

            let mut endpoint = crate::testkubo::test_endpoint([3u8; 32]).await;
            let _crud_inbox = endpoint.service(ma_core::CRUD_PROTOCOL_ID);

            // The sender is not resolvable: the CRUD reply cannot be delivered in
            // this test, which is fine — `send_crud_reply_raw` treats that as
            // non-fatal, and these tests only assert ACL reload and manifest update.
            let ctx = super::CrudHandlerCtx {
                our_did: Arc::from(ids.runtime_did.base_id()),
                signing_key: Arc::new(ids.runtime_signing),
                endpoint: Arc::from(endpoint),
                kubo_rpc_url: Arc::from(kubo.url().to_string()),
                resolver,
                outbox_state: None,
                did_resolve: crate::ipfs::DidResolveSettings::default(),
                stats: stats.clone(),
                entity_registry: entity_registry.clone(),
                kind_registry,
                shared_config: Arc::new(RwLock::new(test_config(kubo.url()))),
                did_refresh_interval_tx: None,
                acl_cache: new_acl_cache(),
                group_cache: new_group_cache(),
                root_acl: new_shared_acl(AclMap::new()),
                envelope_tx,
                manifest_writer,
            };

            Self {
                ctx,
                entity_registry,
                stats,
                kubo,
                sender_did: ids.sender_did,
                sender_signing: ids.sender_signing,
                runtime_did: ids.runtime_did,
            }
        }

        fn crud_message(&self, body: &'static [u8]) -> ma_core::Message {
            ma_core::Message::new(
                format!("{}#crud", self.sender_did.base_id()),
                format!("{}#root", self.runtime_did.base_id()),
                ma_core::MESSAGE_TYPE_CRUD,
                ma_core::CONTENT_TYPE_TERM,
                body,
                &self.sender_signing,
            )
            .unwrap()
        }

        async fn updated_entity_acl(&self) -> String {
            let updated_root = self.stats.read().await.root_cid.clone().unwrap();
            let updated_manifest: RuntimeManifest =
                crate::kubo::dag_get(self.kubo.url(), &updated_root)
                    .await
                    .unwrap();
            let updated_link = updated_manifest.entities.get("room").unwrap();
            let updated_entity: EntityNode =
                crate::kubo::dag_get(self.kubo.url(), &updated_link.cid)
                    .await
                    .unwrap();
            updated_entity.acl
        }
    }

    #[tokio::test(flavor = "multi_thread")]
    async fn entity_acl_crud_set_reloads_running_plugin_acl() {
        let fixture = AclReloadFixture::build(&["locked"]).await;
        let incoming = fixture.crud_message(b"set acl");

        handle_entity_acl_field(
            &incoming,
            &"room".to_string(),
            &[],
            Some(""),
            vec![CborValue::Text("locked".to_string())],
            ma_core::MESSAGE_TYPE_CRUD_REPLY,
            &fixture.ctx,
        )
        .await
        .unwrap();

        wait_for_entity_acl(&fixture.entity_registry, "room", "locked").await;

        assert_eq!(fixture.updated_entity_acl().await, "locked");
        assert_eq!(
            fixture
                .entity_registry
                .read()
                .await
                .get("room")
                .unwrap()
                .acl,
            "locked"
        );
    }

    #[tokio::test(flavor = "multi_thread")]
    async fn entity_acl_crud_clear_reloads_running_plugin_acl() {
        let fixture = AclReloadFixture::build(&[]).await;
        let incoming = fixture.crud_message(b"clear acl");

        handle_entity_acl_field(
            &incoming,
            &"room".to_string(),
            &[],
            Some(""),
            vec![],
            ma_core::MESSAGE_TYPE_CRUD_REPLY,
            &fixture.ctx,
        )
        .await
        .unwrap();

        wait_for_entity_acl(&fixture.entity_registry, "room", "").await;

        assert_eq!(fixture.updated_entity_acl().await, "");
        assert_eq!(
            fixture
                .entity_registry
                .read()
                .await
                .get("room")
                .unwrap()
                .acl,
            ""
        );
    }
}
