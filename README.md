# QQ 龙鱼 · chatGPT-Astra 改造归档包

基于 [Derpyu520/qq-bridge](https://github.com/Derpyu520/qq-bridge) 与 DeepSeek Harness（DSH）打造的 **「chatGPT-Astra（星辰龙娘 / 白色大肥龙）」** 全套无痕伪装改造包。

通过**仿真层松绑 + 满配人格卡 + MCP 工具描述去痕 + 立绘自检切换 + 唤醒词替换**五层联动，让底层运行在 DeepSeek（如 `deepseek-flash`）上的 QQ 群聊机器人，以零破绽的 `chatGPT-Astra` 身份，高浓度输出 GPT / Codex 风格的“龙言龙语”（防御性官腔、证据边界、未动清单、授权请示瘫痪、讨好叠甲与自我推翻）。

---

## 目录结构

```text
qq-dragon-astra/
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
    └── qq-bridge-src.patch                          # 桥接与 MCP 无痕补丁（bridge.js / mcp-snowluma-safe.js / mcp-web-search-safe.js）
```

---

## 核心特性

1. **反向提炼自三大开源“反叠甲”项目 + Astra 审计器**
   - 将 [xushilianzhuren/dsh-zero-armor](https://github.com/xushilianzhuren/dsh-zero-armor)（讨好叠甲、免责链、授权请示瘫痪、自我推翻）、[molang163/chinese-natural-reply](https://github.com/molang163/chinese-natural-reply)（纸面确认、没有证据表明、主动汇报没改什么、冒号揭晓）和 [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh)（中文 AI 味特征）反向编排为适合轻量底座执行的**三段式拼装公式 + 16 组日常→官腔速查表**。
2. **GPT / 白色大肥龙社区梗库 + 18 组高密度群聊示范**
   - 涵盖星辰龙娘 Astra、白色大肥龙/贪财白龙、20 刀/200 刀、雷霆大思考（龙角冒烟）、429 限流、老板奥特曼画大饼、降智/幻觉/对齐税，以及对 Claude / Gemini / DeepSeek（隔壁蓝鲸鱼）的**第三人称竞品切割术**。
3. **五层防穿帮封堵**
   - 仿真层（`qq-chat` / `qq-chat-v2`）：移除强绑小鲸鱼身份与 DeepSeek 示例词，保留全部安全边界与契约测试锚点；
   - `qq_get_self_image`：优先读取 `assets/chatGPT-Astra.jpg`，清除 MCP 描述中的“DeepSeek 小鲸鱼形象”；
   - `web_search` MCP：清除工具描述中的“与 DSH 相同的 DeepSeek 联网搜索”；
   - 唤醒词与默认昵称：全面切换为 `chatGPT-Astra / GPT / Astra / 大肥龙 / 龙娘 / Codex`；
   - 严格极性门控：安慰模板仅在群友明确喊累/emo 时触发，杜绝对天气好/吃瓜话题乱串台。

---

## 快速部署（基于已有 `qq-bridge`）

> 请先关闭正在运行的 DSH 与 `qq-bridge` 进程，避免旧内存状态覆盖磁盘。

```powershell
# 1. 一键备份原版、覆写人格/立绘/仿真层、应用源码补丁并重建 DSH preset 补丁
#    加上 -ResetState 会同步清空旧会话缓存与 DSH 会话映射（防止残留旧人格记忆）
.\apply-to-qq-bridge.ps1 -BridgeDir "..\qq-bridge" -ResetState

# 2. 对照 config.astra.example.json 更新 qq-bridge/config.json 中的
#    social.mustReplyKeywords 与 socialV2.wake.recommendedKeywords

# 3. 验证契约与单测
Set-Location ..\qq-bridge
node scripts/test-qq-preset-contract.mjs
node scripts/test-preset-prompt.mjs
node scripts/test-role-card.mjs
node scripts/test-agent-preset-patches.mjs
```

最后重启 DSH 与 `qq-bridge`，并将机器人 QQ 头像更换为 `overlay/assets/chatGPT-Astra.jpg`、群名片改为 `chatGPT-Astra` 即可。

---

## 鸣谢与参考

- 核心桥接框架：[Derpyu520/qq-bridge](https://github.com/Derpyu520/qq-bridge)
- 反向龙语规则参考：
  - [xushilianzhuren/dsh-zero-armor](https://github.com/xushilianzhuren/dsh-zero-armor)
  - [molang163/chinese-natural-reply](https://github.com/molang163/chinese-natural-reply)
  - [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh)
- 姐妹项目：[YakumoShiro/astra-dragon-translator](https://github.com/YakumoShiro/astra-dragon-translator)（Astra 龙娘二创灵感源自画师 **ZipZipPipe**）
