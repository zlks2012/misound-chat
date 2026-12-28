# MISOUND v3.1.0

临时头像 + 聊天室页面优化版本。

相对 v3.0.0：核心代码 2 个文件变更（`site-home/server.js`、`site-home/prototype/index.html`），并同步更新文档。

## 新增功能

### 临时头像

- 内置 24 个渐变表情头像（猫咪、狐狸、熊猫、企鹅、鲸鱼、独角兽等），零外部依赖、不加载网络图片。
- 进入页可点选头像，也可“随机一个”或“换一套”（同时更换昵称与头像）。
- 头像在麦位、聊天气泡、麦位管理弹层中同步显示；对方与自己的消息均带头像。
- 服务端加入头像白名单校验，`join` / `create` 传入非法值会自动回退为随机头像。
- 房间状态新增 `seatAvatars`，聊天消息新增 `avatar` 字段；不写入 localStorage / Cookie，刷新即换新身份。

### 聊天室房间页优化

- 修复音乐条在 390px 窄屏溢出问题：音源选择与音量滑块收进右侧“音源与音量”弹出面板，点击外部自动收起。
- 合并顶部状态提示：去掉常驻绿色长条，连接状态合并为状态条右侧“实时同步中”，隐身时保留独立提示。
- 麦位区改为圆角卡片容器，头像 54px → 46px，间距收紧；聊天区可用高度由约 54px 提升至约 158px（访客视角更大）。
- 顶栏图标按钮改为 32px 圆角底座；聊天气泡改为青色渐变；输入栏、发送键、底部操作栏比例收紧。
- 提示气泡在房间内自动上移至输入栏上方，不再遮挡输入框。

### 问题修复

- 修复对方消息头像未套用圆形小头像样式的问题。
- 修复进入房间后顶部只显示“房主”徽章、不显示房间名的问题。

## 验证

- 双账号真实浏览器测试：A（狐狸头像）与 B（熊猫头像）进入同一房间，各自发送 3 条消息，双方均实时看到对方消息，头像、气泡、麦位状态全部一致，无 JS 报错。
- 双端语音测试（虚拟麦克风）：双方真实采集并端到端加密，A 收到并解密播放 B 的 145 帧语音、B 收到并解密播放 A 的 161 帧语音，均含有效音频能量，说话状态同步正常。
- 390×844 手机视口实测：页面横向溢出 0，音乐条溢出 0，房间视图无需滚动。
- 线上核验：`https://zwj.76jh.com/chat/prototype/` 返回 200。

## Files

- `site-home/server.js`
- `site-home/prototype/index.html`
- `site-home/assets/app-preview.png`（最新进入页预览图）
- `deliverables/screens/`（8 张 v3.1.0 最新界面截图）
- `package.json`（GitHub Packages npm 软件包配置）
- `.github/workflows/publish-package.yml`（自动发布软件包工作流）
- `README.md`
- `docs/RELEASE.md`
- `docs/RELEASE-v3.0.0.md`（v3.0.0 历史发布说明）
- `.gitignore`（忽略运行日志 `site-home/*.log`）

## 发布附件

- `misound-chat-v3.1.0-source.zip`：完整公开源码与设计资产。
- `misound-chat-v3.1.0-site-deploy.zip`：部署站文件（不含 TLS 私钥）。
- GitHub Packages npm 软件包：`@zlks2012/misound-chat@3.1.0`。

历史版本说明见 `docs/RELEASE-v3.0.0.md`。
