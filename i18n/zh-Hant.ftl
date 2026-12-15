# ma-runtime – 中文（繁體）
lang-name = 中文（繁體）

own-did-published = 自身 DID 文件已發布至 IPNS
own-did-publish-failed = 發布自身 DID 文件失敗
own-did-publish-timeout = 自身 DID 文件發布在 2 分鐘後逾時
started = ma runtime 已啟動
shutdown-requested = 已請求關閉
closing-endpoint = 正在關閉 iroh 端點...
shutdown-complete = 關閉已完成
status-listening = 狀態伺服器正在監聽
ipfs-message-rejected = IPFS 訊息已被拒絕
ctrlc-handler-failed = Ctrl-C 處理程式失敗
node-connected = 節點已連線至協定
received-encrypted-ma-msg = 在 /ma/ipfs/0.0.1 上收到加密 ma 訊息
ping-received = 收到 :ping，發送 :pong
did-publish-request-received = 收到 DID 文件發布請求
document-published = 文件已發布
did-publish-cid-reply-sent = 已為 DID 發布發送 CID 回覆
did-publish-resolve-failed = 無法解析發送方以傳遞 ipfs-publish 回覆
ipfs-store-request-received = 收到 IPFS 儲存請求
ipfs-stored = 內容已儲存至 IPFS
ipfs-store-cid-reply-sent = CID 回覆已發送
ipfs-store-resolve-failed = 無法解析發送方以傳遞 ipfs-store 回覆

# 實體分發
bootstrap-complete = Bootstrap 已完成
entity-loaded = 實體外掛程式已載入
entity-load-failed = 實體外掛程式載入失敗
root-list-entities = #root：列出實體
entity-created = 實體已建立
entity-reloaded = 實體外掛程式已重新載入
entity-deleted = 實體已刪除
entity-states-saving = 正在將實體狀態儲存至 IPFS
entity-state-saving = 正在儲存實體狀態
entity-state-saved = 實體狀態已儲存
entity-state-empty = 外掛程式傳回空狀態，略過儲存
entity-states-saved = 實體狀態已儲存

# 首次啟動 / 自動初始化

# 所有權
runtime-claimed = Runtime 已註冊。

# 受保護的根元素
refuse-delete-root = 堅決拒絕刪除所需根元素
runtime-claim-persisted = 擁有者已寫入設定。


# Namespace creation (:create)
crud-message-received = 收到 CRUD 訊息
crud-acl-updated = 根傳輸 ACL 已更新

# CRUD validation errors
cidv1-required = 值必須是裸 CIDv1（以 'b' 開頭；CIDv0 'Qm…' 不被接受）
config-key-protected = config 鍵 '%key%' 受保護
config-key-no-delete = 無法刪除 daemon config 鍵 '%key%'
config-key-not-manifest = config 鍵 '%key%' 不是已知的 manifest config 鍵
wrong-crud-protocol = 錯誤的 CRUD 協議：%type%
entity-name-invalid = entity 名稱必須是可列印的 UTF-8
reserved-entity-name = entity 名稱 '%name%' 已被保留
genesis-kind-owner-only = 只有 runtime 擁有者才能建立 genesis 類型的 entity
routing-prefix-invalid = 路由前綴無效；請使用非空字串，且不得包含 '#'、'/' 或空白字元

# IPv6 config
ipv6-enabled = IPv6 已啟用 — 同時繫結 IPv4 與 IPv6
ipv6-disabled = IPv6 已停用 — 僅綁定 IPv4（重新啟用需要 restart）
ipv6-enable-restart-required = 已儲存。此變更生效需要 restart。
ipv6-enable-unchanged = ipv6_enable 已設定為該值 — 無變更。

boot-default-root-config-populate-failed = 無法填充預設設定根節點
boot-default-root-config-populated = 預設設定根節點已填充
boot-entity-load-processed = 實體插件已載入
boot-group-load-failed = 啟動時載入群組失敗
boot-group-loaded-into-cache = 群組已載入快取
boot-kinds-overlay-applied = kinds 覆蓋層已套用
boot-kinds-overlay-no-change = kinds 覆蓋層未對清單進行任何變更
boot-load-manifest-for-acl-cache-failed = 載入清單以填充 ACL 快取失敗
boot-minimal-manifest-bootstrapped = 最小清單已初始化
boot-minimal-manifest-not-found = IPNS 中未找到執行時根 CID；正在初始化最小清單
boot-no-root-entity = 預設設定根節點未登錄根實體
boot-reconciled-owners-manifest-failed = 啟動時無法將擁有者調整到清單中
boot-reconciled-owners-persist-failed = 無法將已調整的擁有者儲存到 config.yaml
boot-reconciled-owners-published = 啟動時已將 config.yaml/--owner 中的擁有者調整到清單中
boot-root-acl-load-cache-failed = 啟動時載入根 ACL 失敗
boot-root-acl-load-failed = 從清單載入根 ACL 失敗
boot-root-acl-loaded-from-manifest = 已從清單載入根傳輸 ACL
boot-root-acl-loaded-into-cache = 根 ACL 已載入快取
bootstrap-acl-published = ACL 節點已發布
bootstrap-endpoint-close-stuck = 10 秒後端點仍被正在執行的任務佔用；強制關閉
bootstrap-endpoint-close-timeout = 端點關閉在 5 秒後逾時；強制退出
bootstrap-entity-lifecycle-update-failed = 無法將更新的實體生命週期寫入 IPFS
bootstrap-entity-lifecycle-updated = 實體生命週期已在 IPFS 中更新
bootstrap-entity-node-shutdown-updated = 關機時實體節點已更新
bootstrap-entity-published = 實體節點已發布
bootstrap-entity-registering-prepublished = 正在登錄預發布實體
bootstrap-entity-registry-fetch-failed = 獲取實體節點失敗
bootstrap-entity-registry-kind-extends-failed = 解析 kind 擴展鏈失敗
bootstrap-entity-registry-kind-fetch-failed = 獲取 kind 節點失敗
bootstrap-entity-registry-kind-missing = 清單中未找到 kind；跳過實體
bootstrap-entity-registry-not-in-manifest = 實體在登錄處但不在清單中，跳過
bootstrap-entity-state-save-failed = 儲存實體狀態失敗
bootstrap-entity-state-shutdown-aborted = 關機已中止；執行時保持活躍以便在下次關機嘗試時儲存狀態
bootstrap-entity-state-update-fetch-failed = 獲取實體節點以進行狀態更新失敗
bootstrap-envelope-delivery-failed = 插件信封投遞失敗；信封已丟棄
bootstrap-envelope-open-failed = 插件信封：開啟寄件箱失敗；信封已丟棄
bootstrap-group-published = 群組節點已發布
bootstrap-kind-published = kind 節點已發布
bootstrap-kind-registry-extends-failed = 解析登錄處的 kind 擴展鏈失敗
bootstrap-kind-registry-fetch-log-failed = 獲取登錄處的 kind 節點失敗
bootstrap-kind-registry-hydrated = 已從清單填充 kinds 登錄處
bootstrap-kinds-overlay-pin-update-failed = kinds 覆蓋層後固定/更新失敗
bootstrap-kinds-overlay-published = kinds 覆蓋層後執行時清單已發布
bootstrap-kinds-tree-published = 執行時 kinds 樹已發布
bootstrap-lifecycle-manifest-pin-update-failed = 生命週期持久化後固定/更新失敗
bootstrap-lifecycle-manifest-publish-failed = 生命週期轉換後發布清單失敗
bootstrap-lifecycle-manifest-published = 生命週期轉換後已發布更新的清單
bootstrap-manifest-fetch-failed = 獲取執行時清單失敗
bootstrap-minimal-manifest-failed = 初始化最小清單失敗
bootstrap-remote-root-pin-confirmed = 遠端根固定已確認
bootstrap-remote-root-pin-misconfigured = 遠端根固定設定錯誤
bootstrap-root-acl-published = 根傳輸 ACL 已發布
bootstrap-root-cid-shutdown-persist-failed = 關機時持久化 root_cid 失敗
bootstrap-root-cid-shutdown-publish-failed = 關機時 runtime_ipns 發布失敗
bootstrap-root-cid-shutdown-publish-succeeded = 關機時 runtime_ipns 發布成功
bootstrap-root-cid-shutdown-publish-timeout = 關機時 runtime_ipns 發布逾時
bootstrap-root-pin-replacement-failed = 遠端根固定替換失敗後繼續
bootstrap-root-pin-update-failed = 引導後固定/更新失敗
bootstrap-runtime-manifest-published = 執行時根清單已發布
crud-message-rejected = CRUD 訊息已拒絕
entity-reload-current-node-load-failed = 重載前載入當前實體節點失敗；保留當前插件
entity-reload-failed = 實體重載失敗；在下次重載前停用
entity-reload-kind-extends-failed = 實體重載時解析 kind 擴展鏈失敗
entity-reload-kind-fetch-failed = 實體重載時獲取 kind 節點失敗
entity-reload-kind-lookup-failed = 實體重載時載入清單以查找 kind 失敗
entity-reload-kind-missing = 清單中未找到 kind；無法重載實體
entity-reload-manifest-state-update-failed = 重載前用當前狀態更新清單失敗；保留當前插件
entity-reload-skipped = 重載閘道關閉，跳過實體重載
entity-reload-started = 實體重載已開始
entity-reload-state-persist-failed = 重載前持久化當前狀態失敗；保留當前插件
entity-reload-state-produced-failed = 持久化重載中產生的狀態失敗
entity-reloaded-manifest-update-failed = 在清單中更新已重載的實體失敗
entity-reloaded-manifest-updated = 已在清單中更新已重載的實體
inbox-message-rejected = 收件匣訊息已拒絕
ma-create-entity-already-exists = ma_create_entity：實體已存在；保留當前實體
ma-create-entity-invalid-behaviour = ma_create_entity：無效的 behaviour 參考；已跳過
ma-create-entity-kind-missing = ma_create_entity：登錄處中沒有 kind；已跳過
manifest-pin-update-failed = 清單 pin_update 失敗
plugin-envelope-build-failed = 插件信封：建構訊息失敗；已跳過
plugin-envelope-create-requests-ignored = 插件信封：沒有副作用內容時忽略建立請求
plugin-envelope-local-dispatch-failed = 插件信封：本地分發失敗
plugin-envelope-local-dispatch-finish = 插件信封：本地分發已完成
plugin-envelope-local-dispatch-start = 插件信封：本地分發已開始
plugin-envelope-local-gate-closed = 插件信封：本地分發閘道已關閉
plugin-envelope-local-recipient-unknown = 插件信封：未知的本地收件人；已跳過
plugin-envelope-local-timeout = 插件信封：本地分發逾時
plugin-envelope-recipient-invalid = 插件信封：無效的收件人 DID；已跳過
plugin-envelope-remote-limit = 插件信封：達到遠端投遞限制；信封已丟棄
plugin-outbox-congested = 插件寄件箱壅塞；如果通道填滿，信封可能被丟棄
plugin-outbox-drain-limit = 插件寄件箱排空預算已耗盡；剩餘信封已延遲
schedule-dispatch-firing = 計劃分發正在執行
schedule-entity-not-found = 計劃分發：未找到實體
schedule-random-chain-stopped = 隨機計劃鏈已停止：已被更新的定義取代
schedule-random-create-failed = 建立下一個隨機任務失敗
schedule-random-reschedule-failed = 重新計劃隨機任務失敗
schedule-stale-dispatch-skipped = 跳過計劃分發：過期的計劃
scheduled-dispatch-error = 計劃分發錯誤
scheduled-dispatch-manifest-writer-unavailable = 計劃分發：清單寫入器未就緒；實體狀態待處理

runtime-root-published = 已向 IPNS 發布執行階段根
runtime-root-publish-failed = 向 IPNS 發布執行階段根失敗
runtime-root-publish-timeout = 向 IPNS 發布執行階段根逾時
root-cid-persist-failed = 未能將 root_cid 持久化到 config
