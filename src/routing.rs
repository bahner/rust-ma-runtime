use std::collections::HashMap;
use std::sync::Arc;

use ma_core::Did;

use crate::plugin::{EntityPlugin, EntityRegistry};

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum TargetRoute {
    LocalFragment(String),
    LocalRuntime,
    Remote(Did),
    Invalid,
}

pub fn classify_target(target: &str, our_did: &str) -> TargetRoute {
    let target = target.trim();
    let Ok(target_did) = Did::try_from(target) else {
        return TargetRoute::Invalid;
    };

    if target_did.base_id() != local_base_did(our_did) {
        return TargetRoute::Remote(target_did);
    }

    match target_did.fragment {
        Some(fragment) if !fragment.is_empty() => TargetRoute::LocalFragment(fragment),
        _ => TargetRoute::LocalRuntime,
    }
}

pub fn local_target_fragment(target: &str, our_did: &str) -> Option<String> {
    match classify_target(target, our_did) {
        TargetRoute::LocalFragment(fragment) => Some(fragment),
        _ => None,
    }
}

pub fn local_actor_url(our_did: &str, fragment: &str) -> String {
    format!("{}#{fragment}", local_base_did(our_did))
}

/// Resolve a virtual member fragment to the loaded entity that owns its
/// routing prefix. Exact entity fragments are resolved by the caller before
/// this is consulted, so this only considers routed prefixes.
///
/// The longest matching prefix wins. Ties are broken deterministically by
/// entity name; duplicate prefixes are an operator error and should be
/// reported at load time.
pub async fn resolve_routed_owner(registry: &EntityRegistry, fragment: &str) -> Option<String> {
    let entities = registry.read().await;
    resolve_routed_owner_in(&entities, fragment)
}

/// Synchronous form of [`resolve_routed_owner`] over an already-held registry
/// map. Used by synchronous host functions such as `ma_entity_exists`.
pub fn resolve_routed_owner_in(
    entities: &HashMap<String, Arc<EntityPlugin>>,
    fragment: &str,
) -> Option<String> {
    longest_prefix_match(
        entities.iter().filter_map(|(name, entity)| {
            entity
                .routing_prefix()
                .map(|prefix| (prefix, name.as_str()))
        }),
        fragment,
    )
    .map(ToOwned::to_owned)
}

/// Whether `fragment` names a live local actor: either an exact loaded entity
/// or a virtual-member fragment routed to a loaded host by its `routing`
/// prefix.
pub fn local_actor_exists_in(
    entities: &HashMap<String, Arc<EntityPlugin>>,
    fragment: &str,
) -> bool {
    entities.contains_key(fragment) || resolve_routed_owner_in(entities, fragment).is_some()
}

/// Pure longest-prefix match over `(prefix, owner)` pairs.
fn longest_prefix_match<'a>(
    routes: impl Iterator<Item = (&'a str, &'a str)>,
    fragment: &str,
) -> Option<&'a str> {
    let mut best: Option<(&str, &str)> = None;
    for (prefix, name) in routes {
        if !fragment.starts_with(prefix) {
            continue;
        }
        let better = match best {
            None => true,
            Some((best_prefix, best_name)) => {
                prefix.len() > best_prefix.len()
                    || (prefix.len() == best_prefix.len() && name < best_name)
            }
        };
        if better {
            best = Some((prefix, name));
        }
    }
    best.map(|(_, name)| name)
}

/// Resolve the effective sender for an outbound plugin envelope over an
/// already-held registry map.
///
/// `caller` is the plugin's own entity fragment. `requested` is the optional
/// sender fragment supplied by the plugin (for a virtual member). A plugin may
/// send as itself, or as any member routed to itself; anything else is rejected.
/// The event loop validates a drained batch under one read guard so a
/// concurrent entity deletion cannot remove the routing host between dequeue
/// and sender validation.
pub fn resolve_sender_in(
    entities: &HashMap<String, Arc<EntityPlugin>>,
    caller: &str,
    requested: Option<&str>,
) -> Option<String> {
    let Some(sender) = requested else {
        return Some(caller.to_string());
    };
    if sender == caller {
        return Some(caller.to_string());
    }
    match resolve_routed_owner_in(entities, sender) {
        Some(owner) if owner == caller => Some(sender.to_string()),
        _ => None,
    }
}

fn local_base_did(our_did: &str) -> String {
    Did::try_from(our_did).map_or_else(|_| our_did.trim().to_string(), |did| did.base_id())
}

#[cfg(test)]
mod tests {
    use super::{
        classify_target, local_actor_exists_in, local_actor_url, local_target_fragment,
        longest_prefix_match, resolve_routed_owner, resolve_routed_owner_in, resolve_sender_in,
        TargetRoute,
    };

    #[test]
    fn longest_prefix_match_prefers_more_specific_prefix() {
        let routes = [("gold-", "gold"), ("gold-special-", "special")];
        assert_eq!(
            longest_prefix_match(routes.into_iter(), "gold-special-123"),
            Some("special")
        );
        assert_eq!(
            longest_prefix_match(routes.into_iter(), "gold-123"),
            Some("gold")
        );
    }

    #[test]
    fn longest_prefix_match_ignores_non_matching_fragments() {
        let routes = [("gold-", "gold")];
        assert_eq!(longest_prefix_match(routes.into_iter(), "silver-1"), None);
    }

    #[test]
    fn longest_prefix_match_breaks_ties_by_owner_name() {
        let routes = [("bit-", "zebra"), ("bit-", "alpha")];
        assert_eq!(
            longest_prefix_match(routes.into_iter(), "bit-1"),
            Some("alpha")
        );
    }

    fn test_did(seed: u8) -> String {
        format!(
            "did:ma:{}",
            ma_core::ipns_from_secret([seed; 32]).expect("test IPNS identifier")
        )
    }

    #[test]
    fn classifies_local_fragment_target() {
        let local = test_did(1);
        assert_eq!(
            classify_target(&format!("{local}#concourse"), &local),
            TargetRoute::LocalFragment("concourse".to_string())
        );
    }

    #[test]
    fn classifies_local_runtime_target_without_fragment() {
        let local = test_did(1);
        assert_eq!(classify_target(&local, &local), TargetRoute::LocalRuntime);
    }

    #[test]
    fn classifies_remote_target() {
        let local = test_did(1);
        let remote = test_did(2);
        assert!(matches!(
            classify_target(&format!("{remote}#concourse"), &local),
            TargetRoute::Remote(_)
        ));
    }

    #[test]
    fn rejects_bare_fragment_target() {
        let local = test_did(1);
        assert_eq!(classify_target("#concourse", &local), TargetRoute::Invalid);
    }

    #[test]
    fn extracts_local_target_fragment() {
        let local = test_did(1);
        assert_eq!(
            local_target_fragment(&format!("{local}#rms"), &local).as_deref(),
            Some("rms")
        );
    }

    #[test]
    fn local_actor_url_uses_base_did() {
        let local = test_did(1);
        assert_eq!(
            local_actor_url(&format!("{local}#root"), "room"),
            format!("{local}#room")
        );
    }

    #[tokio::test]
    async fn resolves_routed_owner_and_validates_member_sender() {
        use crate::entity::{EntityNode, Evaluator, KindNode};
        use crate::plugin::{new_entity_registry, DispatchResult, EntityPlugin, NativeActor};
        use std::collections::BTreeMap;
        use std::sync::Arc;

        let mut attributes = BTreeMap::new();
        attributes.insert("routing".to_string(), serde_json::json!("gold-"));
        let kind = KindNode {
            protocol: "/ma/test/gold/0.0.1".to_string(),
            cid: None,
            kind_type: Evaluator::Native,
            behaviour: None,
            behaviour_chain: Vec::new(),
            host_functions: Vec::new(),
            attributes,
            extends: None,
        };
        let node = EntityNode {
            kind: kind.protocol.clone(),
            behaviour: None,
            acl: "open".to_string(),
            state: None,
            parent: None,
            label: None,
            attributes: BTreeMap::new(),
            init: None,
            initialised: true,
            reload_error: None,
        };
        let actor = NativeActor::new(|_| {
            Ok(DispatchResult {
                output: Vec::new(),
                pending_state: None,
                create_requests: Vec::new(),
                delete_requests: Vec::new(),
                behaviour_requests: Vec::new(),
            })
        });
        let (plugin, _) = EntityPlugin::new_native("bank", &node, &kind, actor, Vec::new(), None)
            .expect("native plugin");
        let registry = new_entity_registry();
        registry
            .write()
            .await
            .insert("bank".to_string(), Arc::new(plugin));

        assert_eq!(
            resolve_routed_owner(&registry, "gold-123").await.as_deref(),
            Some("bank")
        );
        assert_eq!(resolve_routed_owner(&registry, "silver-123").await, None);
        let entities = registry.read().await;
        assert_eq!(
            resolve_routed_owner_in(&entities, "gold-123").as_deref(),
            Some("bank")
        );
        assert!(local_actor_exists_in(&entities, "bank"));
        assert!(local_actor_exists_in(&entities, "gold-123"));
        assert!(!local_actor_exists_in(&entities, "silver-123"));
        drop(entities);
        let entities = registry.read().await;
        assert_eq!(
            resolve_sender_in(&entities, "bank", Some("gold-123")).as_deref(),
            Some("gold-123")
        );
        assert_eq!(
            resolve_sender_in(&entities, "bank", Some("silver-123")),
            None
        );
        assert_eq!(
            resolve_sender_in(&entities, "bank", None).as_deref(),
            Some("bank")
        );
    }
}
