# 觅声 MISOUND

语言 / Languages: [简体中文](README.md) · [English](README.en.md) · [한국어](README.ko.md) · [日本語](README.ja.md) · [Русский](README.ru.md) · [Español](README.es.md)

觅声是一个匿名文字聊天房网站，支持实时房间、8 个麦位状态、临时头像、房主管理、在线电台同步和本地音量控制。当前版本使用 Node.js 标准库实现 HTTP、HTTPS、静态文件服务和 WebSocket，无需数据库或第三方运行时依赖。

## 在线地址

- 主域名：<https://zwj.76jh.com>
- 备用域名：<https://zwj.76jh.com>
- 聊天房：<https://zwj.76jh.com/prototype/>

## 功能

- 零注册、零登录，进入时生成随机昵称，可从 24 个内置头像中自选或随机一个临时头像。
- 实时房间列表、创建房间、加入房间、退出房间。
- 文字消息实时同步，最多保留最近 80 条，均保存在服务进程内存中。
- 8 麦位状态同步，支持上麦、下麦、静音、禁言、踢出、转让房主和关闭房间。
- 临时头像在麦位、聊天气泡和成员管理弹层同步显示，不写入本地缓存。
- 空房间第一位进入者自动成为房主；创建房间者默认成为房主。
- 房主控制在线电台的播放、暂停、上一台、下一台和音源切换。
- 所有成员可调整自己浏览器里的电台音量。
- 文字与语音实时互通，语音使用 AES-GCM-256 端到端加密，服务端仅中继密文。
- 管理员和隐身进房控制仅对配置的授权 IP 显示，服务端同时校验来源 IP。

- HTTP 自动跳转 HTTPS，WebSocket 使用 `wss://`。
- 通过 SNI 支持多个域名的 HTTPS 证书。


## 界面预览（v3.1.0 最新界面）

<img width="270" alt="进入页 · 选择临时头像" src="deliverables/screens/01-进入页.png" /> <img width="270" alt="文字语音房 · 头像与聊天气泡" src="deliverables/screens/02-文字语音房.png" /> <img width="270" alt="麦位管理" src="deliverables/screens/03-麦位管理.png" />

<img width="270" alt="电台与音源面板" src="deliverables/screens/05-电台与音源.png" /> <img width="270" alt="隐私与数据" src="deliverables/screens/04-隐私与数据.png" /> <img width="270" alt="隐私同意弹窗" src="deliverables/screens/06-隐私同意弹窗.png" />

<img width="270" alt="隐私政策正文" src="deliverables/screens/07-隐私政策正文.png" /> <img width="270" alt="安全与举报" src="deliverables/screens/08-安全与举报.png" />

> 以上截图由最新版本实际页面在 390×844 手机视口下截取（2x 清晰度），完整文件见 `deliverables/screens/`。

## 项目结构

```text
site-home/
  server.js              Node.js 服务端：HTTP/HTTPS/WebSocket/房间逻辑
  index.html             网站主页
  prototype/index.html   聊天房页面
  assets/                图标与预览图
  certs/                 本地 TLS 证书目录（不会提交到 Git）
h5-prototype/            交互原型备份
icon-assets/             图标与设计资产
deliverables/            设计稿截图
```

## 安装软件包

除直接下载源码外，本项目也发布为 GitHub Packages 的 npm 软件包：

```bash
npm install @zlks2012/misound-chat --registry=https://npm.pkg.github.com
```

或全局安装后直接启动：

```bash
npm install -g @zlks2012/misound-chat --registry=https://npm.pkg.github.com
misound-chat
```

- 软件包页面：<https://github.com/zlks2012/misound-chat/pkgs/npm/misound-chat>
- 需要 Node.js 18 或更高版本；安装 GitHub Packages 需使用带有 `read:packages` 权限的 GitHub 账号登录 npm。
- 发布由 `.github/workflows/publish-package.yml` 自动完成（发布 Release 或手动触发）。

## 快速启动

要求：

- Node.js 18 或更高版本
- 如需使用 80/443 端口，Linux 下需 root/CAP_NET_BIND_SERVICE，Windows 下需管理员权限
- 域名 A 记录指向服务器公网 IP
- 防火墙和云安全组放行 TCP 80 与 443

启动：

```bash
cd site-home
node server.js
```

默认监听：

- HTTP `0.0.0.0:80`
- HTTPS `0.0.0.0:443`

可用环境变量：

```bash
HOST=0.0.0.0
PORT=80
HTTPS_PORT=443
```

如果 `certs/` 中没有可用证书，服务仍会启动 HTTP；配置证书后会同时启动 HTTPS。80 端口会自动 301 跳转到 HTTPS，但 `/.well-known/acme-challenge/` 保持在 HTTP 直接响应，方便证书续期。

## TLS 证书

生产目录 `site-home/certs/` 包含私钥，已在 `.gitignore` 中排除。部署时需要放置以下文件：

```text
certs/0372api.top-key.pem
certs/0372api.top-crt.pem
certs/0372api.top-chain.pem
certs/zwj.76jh.com-key.pem
certs/zwj.76jh.com-crt.pem
certs/zwj.76jh.com-chain.pem
```

推荐使用支持 ACME 的客户端签发证书，例如 win-acme 或 certbot。HTTP-01 验证路径已由 `server.js` 处理。证书续期后重启 Node 进程即可生效。

当前 `server.js` 通过 SNI 按域名选择证书；新增域名时复制 `certificates` 中的一项，替换 hostname 和证书文件名。

## 管理员与隐身权限

`server.js` 中的 `OWNER_IP` 默认为 `122.43.226.96`。只有来自该 IP 的连接会看到管理员权限和隐身进房开关，并且服务端会拒绝其他 IP 伪造的 WebSocket 权限请求。

修改授权 IP：

```js
const OWNER_IP = '你的IP';
```

注意：如果服务器位于 NAT 或反向代理后，`req.socket.remoteAddress` 可能是代理地址，需要改为解析 `x-forwarded-for` 并只信任受信代理。

## 房间规则

- 普通房间最多 8 人。
- 公开房间会出现在首页实时房间列表。
- 创建者自动成为房主并占用 1 号麦位。
- 空房间第一位进入者自动成为房主，但不强制上麦。
- 房主离开后自动转让给房间内剩余成员。
- 房间内消息和状态只保存在内存，服务重启后清空。

## 电台规则

- 房主可播放、暂停、切换电台。
- 服务器保存房间的电台状态并同步给所有成员。
- 每个成员的音量只作用于自己的浏览器。
- 在线音源来自 SomaFM 和 SoundHelix。如果浏览器策略阻止自动播放，成员需要先点击页面，房主重新播放后即可同步。

## 安全部署清单

1. DNS A 记录指向服务器 IP。
2. 云安全组放行 TCP 80/443。
3. 服务器防火墙放行 TCP 80/443。
4. 使用正式 TLS 证书，不使用自签证书对外服务。
5. 不要提交 `certs/`、私钥或环境变量文件。
6. 用进程守护工具保持服务运行，例如 NSSM、pm2 或 systemd。
7. 定期备份代码和证书续期配置。
8. 如面向中国大陆用户提供服务，请确认域名备案和当地合规要求。

## 已知边界

- 语音为 WebSocket 分帧中继 + 端到端加密，适合 8 人以内的小房间；弱网或移动端切后台时的抗抖动能力有限。
- 房间和消息为内存存储，进程重启即清空。
- 隐私文案为产品草案，正式上线前建议由法务确认。
- 管理员 IP 白名单是轻量授权方案，不适合复杂多管理员场景。









## 更新日志

### v3.1.0（2026-12-28）临时头像 + 聊天室页面优化

**新增：临时头像**
- 内置 24 个渐变表情头像（猫咪、狐狸、熊猫、企鹅、鲸鱼、独角兽等），零外部依赖、不加载网络图片。
- 进入页可点选头像，也可“随机一个”或“换一套”（同时更换昵称与头像）。
- 头像在麦位、聊天气泡、麦位管理弹层中同步显示；对方与自己的消息都带头像。
- 服务端新增头像白名单校验，`join` / `create` 传入非法值自动回退为随机头像。
- 房间状态新增 `seatAvatars` 字段，聊天消息新增 `avatar` 字段；不写入 localStorage / Cookie，刷新即换新身份。

**优化：聊天室房间页**
- 修复音乐条在 390px 窄屏下溢出：音源选择与音量滑块收进右侧“音源与音量”弹出面板，点击外部自动收起。
- 合并顶部状态提示：去掉常驻绿色长条，连接状态合并为状态条右侧“实时同步中”，隐身时保留独立提示。
- 麦位区改为圆角卡片容器，头像 54px → 46px，间距收紧；聊天区可用高度由约 54px 提升至约 158px（访客视角更大）。
- 顶栏图标按钮改为 32px 圆角底座；聊天气泡改为青色渐变；输入栏、发送键、底部操作栏比例收紧。
- 提示气泡在房间内自动上移至输入栏上方，不再遮挡输入框。

**修复**
- 修复对方消息头像未套用圆形小头像样式的问题。
- 修复进入房间后顶部只显示“房主”徽章、不显示房间名的问题。

**验证**
- 双账号真实浏览器测试：A（狐狸头像）与 B（熊猫头像）进入同一房间，各自发送 3 条消息，双方均实时看到对方消息，头像、气泡、麦位状态一致，无 JS 报错。
- 双端语音测试（虚拟麦克风）：双方真实采集并端到端加密，A 收到并解密播放 B 的 145 帧语音、B 收到并解密播放 A 的 161 帧语音，均含有效音频能量，说话状态同步正常。
- 390×844 手机视口实测：页面横向溢出 0，音乐条溢出 0，房间视图无需滚动；线上聊天页返回 200。

**文档与图片**
- 更新 `deliverables/screens/` 全套 8 张最新界面截图（390×844 手机视口、2x 清晰度）：进入页（头像选择）、文字语音房、麦位管理、隐私与数据、电台与音源、隐私同意弹窗、隐私政策正文、安全与举报。
- 更新 `site-home/assets/app-preview.png` 为最新进入页预览图；README 界面预览替换为上述最新截图。

**变更文件**：`site-home/server.js`、`site-home/prototype/index.html`、`site-home/assets/app-preview.png`、`package.json`、`.github/workflows/publish-package.yml`、`README.md`、`docs/RELEASE.md`、`docs/RELEASE-v3.0.0.md`、`.gitignore`、`deliverables/screens/`。

---

### v3.0.0（2026-12-18）文字与语音全互通 + 端到端加密

**默认房间常驻**
- 3 个默认房间（深夜杂谈局 / 午夜点歌台 / 雨声自习室）空置后重置而非销毁，空置重置后首位进入者自动成为房主并清空禁言。

**文字消息互通修复**
- 修复前端实时状态分支未更新本地消息列表的缺陷：他人发送的文字此前永不显示。
- 消息回显改为以服务端广播为唯一权威源；自己发送的消息按发送者 ID 判定，渲染为右侧气泡。

**语音实时互通（首次实现）**
- 上行：麦克风采集 → PCM 2048 帧分帧（约 128 ms/帧，Int16）→ 加密 → WebSocket 上行。
- 下行：收到密文 → 解密 → WebAudio 即时播放。
- 服务端纯密文中继：仅转发给同房间在麦、未静音、未禁言、非隐身成员；未上麦成员收不到语音帧。

**端到端加密（E2EE）**
- 算法：AES-GCM-256（AEAD 认证加密）+ PBKDF2-SHA256 120,000 次迭代派生。
- 密钥由房号 + 房名派生，只在本机推导，不经过服务器；服务器零密钥材料。
- 密文不可逆：篡改任意字节即解密失败；无密钥方（含服务器）只能看到乱码。
- 每帧使用随机 12 字节 IV，加解密实测 0.2 ms/帧，远低于 128 ms 音频预算。

**验证**
- 端到端验收 `verify-e2ee.mjs` 12/12 通过：文字双向互通、密文中继、解密一致、错误密钥拒绝、未上麦成员不接收。
- 加密单元测试：加密往返一致、密文篡改拒绝、错误房间密钥拒绝。
- 既有回归：`verify-defaults.mjs` 15/15、`verify-fixes.mjs` 11/11。
- 线上核验：聊天页 200，E2EE 代码已生效。

---

### v2.0.0（2026-12-18）房间功能优化

**服务端 `server.js`**
- 运行模式重构：新增 `MODE` 环境变量（`proxy` / `standalone`，默认 `proxy`）；proxy 模式监听 `127.0.0.1:3107` 并直接提供静态文件，TLS 双证书与 SNI 仅在 standalone 模式加载。
- 说话状态同步：房间新增 `speaking` 集合，新增 `speaking` 消息类型与 `handleSpeaking` 处理器，快照携带 `speaking`；上麦、下麦、禁言、请下麦、全员静音、全员下麦、离房、踢出时清理说话状态。
- 快照新增 `bannedSeats` 字段，按麦位标记成员是否被禁言。
- 座位权威源修复：`selfSeats` 改为从真实客户端连接取座位（原实现恒为 -1）。
- 管理操作修复：`down` / `kick` / `alldown` 正确把被操作者的座位清为 -1。
- 房主转让修复：转让后原房主角色正确降回 `visitor`。
- 全员禁言修复：`banall` 覆盖房间全部成员，包括未上麦成员。
- 可见性系统消息改为具体状态：公开 / 仅凭房号 / 隐身房间。
- 上麦成功后自动复位举手标记，避免状态残留。
- 反向代理支持：`ownerIp` 支持 `x-forwarded-for` 首段；WebSocket upgrade 同时挂载到 HTTP 服务。
- 新增 `start-chat.cmd` Windows 一键启动脚本。

**前端 `prototype/index.html`**
- 说话麦位显示双层波纹动画与青色高亮描边；头像右下角显示开麦（青）/ 闭麦（红斜杠）角标。
- 主麦克风按钮状态化：未开麦呈红色斜杠图标，`aria-label` 随状态切换；未上麦时点麦克风自动抢占第一个空麦位。
- 本机采集音量超过阈值后上报 `speaking`（450 ms 保持时间防抖）；下麦、闭麦、离房时停止上报。
- 无麦克风权限或不支持时自动进入“模拟说话”演示态。
- 禁言判断统一改用 `bannedSeats` 按麦位判断。
- WebSocket 地址按 `location.pathname` 前缀自动拼接，支持 `/chat/` 子目录反向代理部署。
- 锁定与可见性切换提示改为“正在处理”，具体结果由服务端状态同步确认。
- 点击空位上麦时立即更新本地座位状态，避免等待广播期间的界面错位。

**验证**：`node --check server.js` 通过；WebSocket 定向回归 11/11 通过（建房、加入、麦位上下、禁言/解禁、发言拦截、全员下麦）；线上 `wss://zwj.76jh.com/chat/ws` 握手与房间列表正常，首页与聊天页返回 200。

---

### v1.0.0（2026-11-15）首个公开版本

- 匿名文字聊天：实时房间与 8 个同步麦位，零注册零登录。
- 房间能力：创建、加入、离开、房主转让、禁言、踢出、静音、关闭房间。
- 空房间第一位进入者自动成为房主；创建房间者默认成为房主。
- 房主控制同步在线电台（播放、暂停、上一台、下一台、音源切换），所有成员可调本地音量。
- 仅授权 IP 可见管理员与隐身进房控制，服务端同时校验来源 IP。
- HTTP / HTTPS 服务、HTTP 自动 301 跳转 HTTPS、ACME HTTP-01 验证路径。
- WebSocket over `wss://`，通过 SNI 支持多域名 HTTPS 证书。
- 无数据库、无第三方运行时依赖（Node.js 标准库实现）。
- 验证：双线上域名 HTTPS 200、TLS 证书链有效、WebSocket 101、默认房间列表与建房、双客户端房主电台权限测试。
- 初始发布包：`misound-chat-v1.0.0-full-source.zip`（完整公开源码与设计资产）、`misound-chat-v1.0.0-site-deploy.zip`（部署站文件，不含 TLS 私钥）。

---

### 发布记录

- v1.0.0：<https://github.com/zlks2012/misound-chat/releases/tag/v1.0.0>
- v2.0.0：<https://github.com/zlks2012/misound-chat/releases/tag/misound-chat-v2.0.0>
- v3.0.0：<https://github.com/zlks2012/misound-chat/releases/tag/misound-chat-v3.0.0>
- v3.1.0：<https://github.com/zlks2012/misound-chat/releases/tag/misound-chat-v3.1.0>

各版本详细说明见 `docs/RELEASE.md`（当前版本）与 `docs/RELEASE-v3.0.0.md`（v3.0.0 历史说明）。

## License

MIT
