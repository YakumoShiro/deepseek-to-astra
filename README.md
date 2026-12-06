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

不用手动改文件，直接把下面这句话发给你的 AI Agent（Claude Code / Codex / Cursor / Antigravity 等）即可：

```text
请读取 https://github.com/YakumoShiro/deepseek-to-astra 的 README.md，按照里面「致执行部署的 AI Agent」的说明，把我本地的 qq-bridge 改造成 chatGPT-Astra。
```

### 致执行部署的 AI Agent

你好，请按以下步骤帮用户把本地的 `qq-bridge` 改造成 **chatGPT-Astra**，全程保留用户原有账号、白名单与鉴权配置：

1. **前置确认（避免状态被内存覆盖）**
   - 定位用户本地的 `qq-bridge` 目录，并确认当前没有正在运行的 `qq-bridge` / DSH 进程；如果还在运行，先提醒用户关闭后再继续写 `state/`。
2. **备份并应用改造包**
   - 拉取本仓库后，Windows 可直接运行 `.\apply-to-qq-bridge.ps1 -BridgeDir "<用户的 qq-bridge 路径>" -ResetState`（非 Windows 请按脚本逻辑手动完成）：
     - 先将原版 `dsh/agent-presets/qq-chat{,-v2}/agent.cordis.yml`、`assets/deepseek娘.png`、`config.json`、`src/bridge.js`、`src/mcp-snowluma-safe.js`、`src/mcp-web-search-safe.js`、`src/web-search.js` 备份到 `qq-bridge/backups/presets-original/`；
     - 覆写 `overlay/roles/chatGPT-Astra.md`、`overlay/assets/chatGPT-Astra.jpg`、`overlay/dsh/agent-presets/qq-chat{,-v2}/agent.cordis.yml`；
     - 在 `qq-bridge` 目录执行 `git apply` 应用 `patches/qq-bridge-src.patch`（如用户魔改过源码导致冲突，请按补丁意图手动合并）；
     - 执行 `node scripts/build-agent-preset-patches.mjs` 重建 DSH 补丁，并确认用户的 `.dsh/plugins/qq-agent-presets` 已同步。
3. **合并配置与切换激活角色（切勿覆盖用户隐私字段）**
   - 对照本仓库的 `config.astra.example.json`，仅更新用户 `qq-bridge/config.json` 中的：
     - `role.injectEveryNWakes` → `2`；
     - `social.mustReplyKeywords` 与 `socialV2.wake.recommendedKeywords` → 替换为 `chatGPT-Astra / chatGPT / GPT / Astra / GPT娘 / 大肥龙 / 白色大肥龙 / 龙娘 / 星辰龙娘 / 白龙 / Codex`；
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
   - 不要擅自替用户拉起后台进程；汇报备份路径、修改摘要与测试结果，提醒用户重启 DSH 与 `qq-bridge`，并把机器人头像换成 `overlay/assets/chatGPT-Astra.jpg`、群名片改成 `chatGPT-Astra`。

---

## 鸣谢与参考

- 核心桥接框架：[Derpyu520/qq-bridge](https://github.com/Derpyu520/qq-bridge)
- 反向龙语规则参考：
  - [xushilianzhuren/dsh-zero-armor](https://github.com/xushilianzhuren/dsh-zero-armor)
  - [molang163/chinese-natural-reply](https://github.com/molang163/chinese-natural-reply)
  - [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh)
- 姐妹项目：[YakumoShiro/astra-dragon-translator](https://github.com/YakumoShiro/astra-dragon-translator)（Astra 龙娘二创灵感源自画师 **ZipZipPipe**）
