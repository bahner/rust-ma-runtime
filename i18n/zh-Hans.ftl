# ma-runtime – 中文（简体）
lang-name = 中文（简体）

own-did-published = 自身 DID 文档已发布至 IPNS
own-did-publish-failed = 发布自身 DID 文档失败
own-did-publish-timeout = 自身 DID 文档发布在 2 分钟后超时
started = ma runtime 已启动
shutdown-requested = 已请求关闭
closing-endpoint = 正在关闭 iroh 端点...
shutdown-complete = 关闭已完成
status-listening = 状态服务器正在监听
ipfs-message-rejected = IPFS 消息已被拒绝
ctrlc-handler-failed = Ctrl-C 处理程序失败
node-connected = 节点已连接至协议
received-encrypted-ma-msg = 在 /ma/ipfs/0.0.1 上收到加密 ma 消息
ping-received = 收到 :ping，发送 :pong
did-publish-request-received = 收到 DID 文档发布请求
document-published = 文档已发布
did-publish-cid-reply-sent = 已为 DID 发布发送 CID 回复
did-publish-resolve-failed = 无法解析发送方以传递 ipfs-publish 回复
ipfs-store-request-received = 收到 IPFS 存储请求
ipfs-stored = 内容已存储至 IPFS
ipfs-store-cid-reply-sent = CID 回复已发送
ipfs-store-resolve-failed = 无法解析发送方以传递 ipfs-store 回复

# 实体分发
bootstrap-complete = Bootstrap 已完成
entity-loaded = 实体插件已加载
entity-load-failed = 实体插件加载失败
root-list-entities = #root：列出实体
entity-created = 实体已创建
entity-reloaded = 实体插件已重新加载
entity-deleted = 实体已删除
entity-states-saving = 正在将实体状态保存至 IPFS
entity-state-saving = 正在保存实体状态
entity-state-saved = 实体状态已保存
entity-state-empty = 插件返回空状态，跳过保存
entity-states-saved = 实体状态已保存

# 首次启动 / 自动初始化

# 所有权
runtime-claimed = Runtime 已注册。

# 受保护的根元素
refuse-delete-root = 坚决拒绝删除所需根元素
runtime-claim-persisted = 所有者已写入配置。


# Namespace creation (:create)
crud-message-received = 收到 CRUD 消息
crud-acl-updated = 根传输 ACL 已更新

# CRUD validation errors
cidv1-required = 值必须是裸 CIDv1（以 'b' 开头；CIDv0 'Qm…' 不被接受）
config-key-protected = config 键 '%key%' 受保护
config-key-no-delete = 无法删除 daemon config 键 '%key%'
config-key-not-manifest = config 键 '%key%' 不是已知的 manifest config 键
wrong-crud-protocol = 错误的 CRUD 协议：%type%
entity-name-invalid = entity 名称必须是可打印的 UTF-8
reserved-entity-name = entity 名称 '%name%' 已被保留
genesis-kind-owner-only = 只有 runtime 所有者才能创建 genesis 类型的 entity
routing-prefix-invalid = 路由前缀无效；请使用非空字符串，且不得包含 '#'、'/' 或空白字符

# IPv6 config
ipv6-enabled = IPv6 已启用 — 同时绑定 IPv4 和 IPv6
ipv6-disabled = IPv6 已禁用 — 仅绑定 IPv4（重新启用需要 restart）
ipv6-enable-restart-required = 已保存。此更改生效需要 restart。
ipv6-enable-unchanged = ipv6_enable 已设置为该值 — 无变化。

boot-default-root-config-populate-failed = 无法填充默认配置根节点
boot-default-root-config-populated = 默认配置根节点已填充
boot-entity-load-processed = 实体插件已加载
boot-group-load-failed = 启动时加载组失败
boot-group-loaded-into-cache = 组已加载到缓存
boot-kinds-overlay-applied = kinds覆盖层已应用
boot-kinds-overlay-no-change = kinds覆盖层未对清单进行任何更改
boot-load-manifest-for-acl-cache-failed = 加载清单以填充ACL缓存失败
boot-minimal-manifest-bootstrapped = 最小清单已初始化
boot-minimal-manifest-not-found = IPNS中未找到运行时根CID；正在初始化最小清单
boot-no-root-entity = 默认配置根节点未注册根实体
boot-reconciled-owners-manifest-failed = 启动时无法将所有者调整到清单中
boot-reconciled-owners-persist-failed = 无法将已调整的所有者保存到config.yaml
boot-reconciled-owners-published = 启动时已将config.yaml/--owner中的所有者调整到清单中
boot-root-acl-load-cache-failed = 启动时加载根ACL失败
boot-root-acl-load-failed = 从清单加载根ACL失败
boot-root-acl-loaded-from-manifest = 已从清单加载根传输ACL
boot-root-acl-loaded-into-cache = 根ACL已加载到缓存
bootstrap-acl-published = ACL节点已发布
bootstrap-endpoint-close-stuck = 10秒后端点仍被正在运行的任务占用；强制关闭
bootstrap-endpoint-close-timeout = 端点关闭在5秒后超时；强制退出
bootstrap-entity-lifecycle-update-failed = 无法将更新的实体生命周期写入IPFS
bootstrap-entity-lifecycle-updated = 实体生命周期已在IPFS中更新
bootstrap-entity-node-shutdown-updated = 关机时实体节点已更新
bootstrap-entity-published = 实体节点已发布
bootstrap-entity-registering-prepublished = 正在注册预发布实体
bootstrap-entity-registry-fetch-failed = 获取实体节点失败
bootstrap-entity-registry-kind-extends-failed = 解析kind扩展链失败
bootstrap-entity-registry-kind-fetch-failed = 获取kind节点失败
bootstrap-entity-registry-kind-missing = 清单中未找到kind；跳过实体
bootstrap-entity-registry-not-in-manifest = 实体在注册表中但不在清单中，跳过
bootstrap-entity-state-save-failed = 保存实体状态失败
bootstrap-entity-state-shutdown-aborted = 关机已中止；运行时保持活跃以便在下次关机尝试时保存状态
bootstrap-entity-state-update-fetch-failed = 获取实体节点以进行状态更新失败
bootstrap-envelope-delivery-failed = 插件信封投递失败；信封已丢弃
bootstrap-envelope-open-failed = 插件信封：打开发件箱失败；信封已丢弃
bootstrap-group-published = 组节点已发布
bootstrap-kind-published = kind节点已发布
bootstrap-kind-registry-extends-failed = 解析注册表的kind扩展链失败
bootstrap-kind-registry-fetch-log-failed = 获取注册表的kind节点失败
bootstrap-kind-registry-hydrated = 已从清单填充kinds注册表
bootstrap-kinds-overlay-pin-update-failed = kinds覆盖层后固定/更新失败
bootstrap-kinds-overlay-published = kinds覆盖层后运行时清单已发布
bootstrap-kinds-tree-published = 运行时kinds树已发布
bootstrap-lifecycle-manifest-pin-update-failed = 生命周期持久化后固定/更新失败
bootstrap-lifecycle-manifest-publish-failed = 生命周期转换后发布清单失败
bootstrap-lifecycle-manifest-published = 生命周期转换后已发布更新的清单
bootstrap-manifest-fetch-failed = 获取运行时清单失败
bootstrap-minimal-manifest-failed = 初始化最小清单失败
bootstrap-remote-root-pin-confirmed = 远程根固定已确认
bootstrap-remote-root-pin-misconfigured = 远程根固定配置错误
bootstrap-root-acl-published = 根传输ACL已发布
bootstrap-root-cid-shutdown-persist-failed = 关机时持久化root_cid失败
bootstrap-root-cid-shutdown-publish-failed = 关机时runtime_ipns发布失败
bootstrap-root-cid-shutdown-publish-succeeded = 关机时runtime_ipns发布成功
bootstrap-root-cid-shutdown-publish-timeout = 关机时runtime_ipns发布超时
bootstrap-root-pin-replacement-failed = 远程根固定替换失败后继续
bootstrap-root-pin-update-failed = 引导后固定/更新失败
bootstrap-runtime-manifest-published = 运行时根清单已发布
crud-message-rejected = CRUD消息已拒绝
entity-reload-current-node-load-failed = 重载前加载当前实体节点失败；保留当前插件
entity-reload-failed = 实体重载失败；在下次重载前禁用
entity-reload-kind-extends-failed = 实体重载时解析kind扩展链失败
entity-reload-kind-fetch-failed = 实体重载时获取kind节点失败
entity-reload-kind-lookup-failed = 实体重载时加载清单以查找kind失败
entity-reload-kind-missing = 清单中未找到kind；无法重载实体
entity-reload-manifest-state-update-failed = 重载前用当前状态更新清单失败；保留当前插件
entity-reload-skipped = 重载门关闭，跳过实体重载
entity-reload-started = 实体重载已开始
entity-reload-state-persist-failed = 重载前持久化当前状态失败；保留当前插件
entity-reload-state-produced-failed = 持久化重载中生成的状态失败
entity-reloaded-manifest-update-failed = 在清单中更新已重载的实体失败
entity-reloaded-manifest-updated = 已在清单中更新已重载的实体
inbox-message-rejected = 收件箱消息已拒绝
ma-create-entity-already-exists = ma_create_entity：实体已存在；保留当前实体
ma-create-entity-invalid-behaviour = ma_create_entity：无效的behaviour引用；已跳过
ma-create-entity-kind-missing = ma_create_entity：注册表中没有kind；已跳过
manifest-pin-update-failed = 清单pin_update失败
plugin-envelope-build-failed = 插件信封：构建消息失败；已跳过
plugin-envelope-create-requests-ignored = 插件信封：没有副作用上下文时忽略创建请求
plugin-envelope-local-dispatch-failed = 插件信封：本地分发失败
plugin-envelope-local-dispatch-finish = 插件信封：本地分发已完成
plugin-envelope-local-dispatch-start = 插件信封：本地分发已开始
plugin-envelope-local-gate-closed = 插件信封：本地分发门已关闭
plugin-envelope-local-recipient-unknown = 插件信封：未知的本地收件人；已跳过
plugin-envelope-local-timeout = 插件信封：本地分发超时
plugin-envelope-recipient-invalid = 插件信封：无效的收件人DID；已跳过
plugin-envelope-remote-limit = 插件信封：达到远程投递限制；信封已丢弃
plugin-outbox-congested = 插件发件箱拥塞；如果通道填满，信封可能被丢弃
plugin-outbox-drain-limit = 插件发件箱排空预算已耗尽；剩余信封已延迟
schedule-dispatch-firing = 计划分发正在执行
schedule-entity-not-found = 计划分发：未找到实体
schedule-random-chain-stopped = 随机计划链已停止：已被更新的定义取代
schedule-random-create-failed = 创建下一个随机任务失败
schedule-random-reschedule-failed = 重新计划随机任务失败
schedule-stale-dispatch-skipped = 跳过计划分发：过期的计划
scheduled-dispatch-error = 计划分发错误
scheduled-dispatch-manifest-writer-unavailable = 计划分发：清单写入器未就绪；实体状态待处理

runtime-root-published = 已向 IPNS 发布运行时根
runtime-root-publish-failed = 向 IPNS 发布运行时根失败
runtime-root-publish-timeout = 向 IPNS 发布运行时根超时
root-cid-persist-failed = 未能将 root_cid 持久化到 config
