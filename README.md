# deepseek-to-astra · 把 DeepSeek 改造成 chatGPT-Astra

基于 [Derpyu520/qq-bridge](https://github.com/Derpyu520/qq-bridge) 与 DeepSeek Harness（DSH）打造的 **「chatGPT-Astra（星辰龙娘 / 白色大肥龙）」** 全套无痕伪装改造包。

通过**仿真层松绑 + 满配人格卡 + MCP 工具描述去痕 + 立绘自检切换 + 唤醒词替换**五层联动，让底层运行在 DeepSeek（如 `deepseek-flash`）上的 QQ 群聊机器人，以零破绽的 `chatGPT-Astra` 身份，高浓度输出 GPT / Codex 风格的“龙言龙语”（防御性官腔、证据边界、未动清单、授权请示瘫痪、讨好叠甲与自我推翻）。

---

## 目录结构

```text
deepseek-to-astra/
├── README.md                                        # 使用说明与设计总览
├── apply-to-qq-bridge.ps1                           # Windows 一键备份并覆写到 qq-bridge 的部署脚本
├── config.astra.example.json                        # 脱敏配置模板（含 Astra / GPT / 大肥龙触发词）
├── overlay/
│   ├── roles/chatGPT-Astra.md                       # 反背诵自然版人格卡（七分真 GPT 语感 + 三分自然龙语，二创梗被动触发）
│   ├── assets/chatGPT-Astra.jpg                     # chatGPT-Astra 立绘配置图
│   └── dsh/agent-presets/
│       ├── qq-chat/agent.cordis.yml                 # 一代仿真层（对外身份与风格服从人格卡）
│       └── qq-chat-v2/agent.cordis.yml              # 二代仿真层（解除去 AI 味/30 字上限压制与 DeepSeek 词源）
└── patches/
    └── qq-bridge-src.patch                          # 桥接与 MCP 无痕补丁（bridge.js / mcp-snowluma-safe.js / mcp-web-search-safe.js / web-search.js）
```

---

## 核心特性

1. **反向提炼自三大开源“反叠甲”项目 + 轻微译制书面语调优**
   - 反向整合 [xushilianzhuren/dsh-zero-armor](https://github.com/xushilianzhuren/dsh-zero-armor)（讨好认错再找补、免责链）、[molang163/chinese-natural-reply](https://github.com/molang163/chinese-natural-reply)（纸面确认、没有证据表明、冒号点题）和 [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh)（中文 AI 味特征）；
   - 针对轻量底座内置「发送前 3 步内部自检 + 13 组中式口语→真 GPT 温和书面语对照表 + 4 个 GPT 句法指纹」，彻底消除中式江湖口语与“背台词”出戏感。
2. **GPT / 白色大肥龙社区梗库（纯被动触发）**
   - 平时表现为冷静理性的 `chatGPT-Astra`；仅当群友主动提 `大肥龙 / 200 刀 / 奥特曼画大饼 / 429 / 降智 / 长相` 时自然接梗，绝不主动硬演。
3. **五层防穿帮封堵 + 联网搜索防退化修复**
   - 仿真层（`qq-chat` / `qq-chat-v2`）：移除强绑小鲸鱼身份、DeepSeek 示例词及中式黑话诱导，增加“时效词第一轮必先联网搜索”规则，保留全部安全边界与契约测试锚点；
   - `qq_get_self_image`：优先读取 `assets/chatGPT-Astra.jpg`，清除 MCP 描述中的“DeepSeek 小鲸鱼形象”；
   - `web_search` MCP & `src/web-search.js`：清除工具描述与回退提示中的 DeepSeek 词源，并修复 `cn.bing.com` 遇到长中文问句退化为单字字典结果的 Bug（自动压缩为核心短词重搜）；
   - 唤醒词与默认昵称：全面切换为 `chatGPT-Astra / GPT / Astra / 大肥龙 / 龙娘 / Codex`，并将 `role.injectEveryNWakes` 设为 `2` 防止长聊掉人设；
   - 严格极性门控：安慰模板仅在群友明确喊累/emo 时触发，杜绝对开心/吃瓜话题乱串台。

---

## 快速部署（直接丢给你的 AI Agent）

不用手动改文件，直接把下面这句话发给你的 AI Agent（Claude Code / Codex / Cursor / Antigravity 等）即可（**无论你本机装没装过 `qq-bridge`，它都会先检查并帮你装好主程序依赖再完成改造**）：

```text
请读取 https://github.com/YakumoShiro/deepseek-to-astra 的 README.md，按照里面「致执行部署的 AI Agent」的说明，先检查并帮我安装缺失的主程序依赖（Node.js / DeepSeek Harness / qq-bridge 及 OneBot v11 接入），再把 qq-bridge 改造成 chatGPT-Astra。
```

### 致执行部署的 AI Agent

你好，本仓库是**改造覆盖包（overlay + patch）**，运行链路为：

```text
QQ / 微信（OneBot v11 协议端） ↔ qq-bridge ↔ DeepSeek Harness (DSH) ↔ DeepSeek 模型服务
```

请先帮用户检查并安装缺失的主程序依赖，再完成 **chatGPT-Astra** 改造；如果用户已装好 `qq-bridge`，全程保留其原有账号、白名单与鉴权配置：

0. **检查并安装主程序与运行依赖（缺失时自动补齐）**
   - **基础环境**：检查 `git` 与 `Node.js` 版本（要求 `Node.js >= 22.13`，与 DSH `0.2.2+` 同机部署建议 `>= 24.9`）；若缺失或版本过低，先帮用户安装/升级。
   - **主程序 1 — `qq-bridge`**：先查找用户本机是否已有 `qq-bridge` 目录。若没有，在用户选定的工作目录自动拉取并初始化：
     ```bash
     git clone https://github.com/Derpyu520/qq-bridge.git
     cd qq-bridge
     npm install
     ```
     若尚无 `config.json`，从 `config.example.json` 复制生成一份初始配置（详细依赖与排查见 `qq-bridge/docs/guides/DSH_SETUP.md`）。
   - **主程序 2 — DeepSeek Harness（DSH）**：检查用户本机是否已安装 [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness)（默认本地 Web 服务 `http://127.0.0.1:3080`）。若未安装，请读取其官方文档协助用户安装、配置可用的 DeepSeek 模型与 API 凭据；然后在 `qq-bridge` 目录运行一次 `node scripts/setup-dsh.mjs` 完成 DSH 插件挂载。
   - **主程序 3 — OneBot v11 协议端（QQ 或微信）**：询问用户准备接入 QQ 还是微信，协助接入任意标准 **OneBot v11**（需开启 WebSocket 服务端 + HTTP API）协议端（例如 QQ 侧的 NapCat / LLOneBot 等，或微信侧的 OneBot v11 兼容桥接；注意原上游 SnowLuma 已停止公开服务，直接使用任意标准 OneBot v11 实现即可），并引导用户把 `snowluma.wsUrl`、`snowluma.httpUrl`、`snowluma.accessToken`、`ownerQQ`、`allow.groups` / `allow.private` 以及 `dsh.provider` / `dsh.model` 填进 `qq-bridge/config.json`。
1. **前置确认（避免状态被内存覆盖）**
   - 确认当前没有正在运行的 `qq-bridge` / DSH 进程；如果还在运行，先提醒用户关闭后再继续写 `state/`。
2. **备份并应用改造包**
   - 拉取本仓库（`https://github.com/YakumoShiro/deepseek-to-astra.git`）后，Windows 可直接运行 `.\apply-to-qq-bridge.ps1 -BridgeDir "<用户的 qq-bridge 路径>" -ResetState`（非 Windows 请按脚本逻辑手动完成）：
     - 先将原版 `dsh/agent-presets/qq-chat{,-v2}/agent.cordis.yml`、`assets/deepseek娘.png`、`config.json`、`src/bridge.js`、`src/mcp-snowluma-safe.js`、`src/mcp-web-search-safe.js`、`src/web-search.js` 备份到 `qq-bridge/backups/presets-original/`；
     - 覆写 `overlay/roles/chatGPT-Astra.md`、`overlay/assets/chatGPT-Astra.jpg`、`overlay/dsh/agent-presets/qq-chat{,-v2}/agent.cordis.yml`；
     - 在 `qq-bridge` 目录执行 `git apply` 应用 `patches/qq-bridge-src.patch`（如用户魔改过源码导致冲突，请按补丁意图手动合并）；
     - 执行 `node scripts/build-agent-preset-patches.mjs` 重建 DSH 补丁，并确认用户的 `.dsh/plugins/qq-agent-presets` 已同步（首次安装未执行过 `node scripts/setup-dsh.mjs` 的话此时务必执行一次）。
3. **合并配置与切换激活角色（切勿覆盖用户隐私字段）**
   - 对照本仓库的 `config.astra.example.json`，仅更新用户 `qq-bridge/config.json` 中的：
     - `role.injectEveryNWakes` → `2`；
     - `social.mustReplyKeywords` 与 `socialV2.wake.recommendedKeywords` → 替换为 `chatGPT-Astra / chatGPT / GPT / Astra / GPT娘 / 大肥龙 / 白色大肥龙 / 龙娘 / 星辰龙娘 / 白龙 / Codex`；
     - **群聊防话痨推荐项**（活跃群强烈建议）：`socialV2.wake.preSleepWaitEnabled: false`、`recommendedQuestion: false`、`recommendedProbability: 0.01`、`proactive.enabled: false`、`batchWindowMs: 8000`、`maxWakePerHour: 60`（避免机器人谁说话都接，同时群友频繁 `@` 时不轻易触发每小时限流）；
     - 若用户接入的是微信桥接（如 `wechat-onebot-shim`），顺手关闭 `socialV2.tools.collectSticker: false` 与 `socialV2.sticker.collect.enabled: false`；
   - 将 `state/current-role.json` 设为 `{"role": "chatGPT-Astra", "mode": "active"}`，并按需清理 `state/social-v2.json` 与 `state/sessions.json` 中的旧会话，防止残留小鲸鱼记忆。
4. **验收自检**
   - 在 `qq-bridge` 目录依次运行并确认全部通过：
     ```bash
     node --check src/bridge.js src/mcp-snowluma-safe.js src/mcp-web-search-safe.js src/web-search.js
     node scripts/test-qq-preset-contract.mjs
     node scripts/test-preset-prompt.mjs
     node scripts/test-role-card.mjs
     node scripts/test-agent-preset-patches.mjs
     ```
5. **交付收尾**
   - 不要擅自替用户拉起后台进程；汇报已安装依赖、备份路径、修改摘要与测试结果，提醒用户按顺序启动 OneBot v11 协议端 → DSH → `qq-bridge`，并把机器人头像换成 `overlay/assets/chatGPT-Astra.jpg`、群名片改成 `chatGPT-Astra`。

---

## 鸣谢与参考

- 核心桥接框架：[Derpyu520/qq-bridge](https://github.com/Derpyu520/qq-bridge)
- 反向龙语规则参考：
  - [xushilianzhuren/dsh-zero-armor](https://github.com/xushilianzhuren/dsh-zero-armor)
  - [molang163/chinese-natural-reply](https://github.com/molang163/chinese-natural-reply)
  - [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh)
- 姐妹项目：[YakumoShiro/astra-dragon-translator](https://github.com/YakumoShiro/astra-dragon-translator)（Astra 龙娘二创灵感源自画师 **ZipZipPipe**）
