# codex-claude

用 Codex (ChatGPT Team) OAuth 额度运行 Claude Code 的工具集。

## 原理

```
┌─────────────┐      ┌───────────────────┐      ┌──────────────┐
│ Claude Code │ ───→ │ claude-code-proxy  │ ───→ │ Codex API    │
│  (本地CLI)  │      │ (本地代理, :18765) │      │ (OpenAI后端) │
└─────────────┘      └───────────────────┘      └──────────────┘
```

`claude-code-proxy` 把 Codex/ChatGPT 的 API 翻译成 Anthropic 兼容格式，让 Claude Code 能通过 Codex OAuth 额度运行。

## 前置依赖

- [claude-code-proxy](https://github.com/raine/claude-code-proxy) — 安装后确保在 PATH 中
- [Claude Code](https://claude.ai/code) — `npm i -g @anthropic-ai/claude-code`

## 安装

```bash
# 克隆仓库
git clone https://github.com/Hushengjing/codex-claude.git

# 将脚本放入 PATH（二选一）
ln -s $(pwd)/codex-claude/codex-claude ~/bin/codex-claude
# 或
cp codex-claude/codex-claude ~/bin/
cp codex-claude/ccp-auth ~/bin/

chmod +x ~/bin/codex-claude ~/bin/ccp-auth
```

## 使用

### codex-claude — 主启动脚本

```bash
codex-claude                        # 交互模式，默认 gpt-5.6-terra (Sonnet级)
codex-claude plan                   # plan 模式，自动切 gpt-5.6-sol (Opus级)
codex-claude --model gpt-5.6-luna   # 指定模型 (Haiku级)
codex-claude -p "你好"              # print 模式
codex-claude stop                   # 停掉后台代理
codex-claude status                 # 查看代理/auth 状态
```

**模型对应关系：**

| Codex 模型 | 对应 Claude 级别 | 用途 |
|-----------|-----------------|------|
| gpt-5.6-sol | Opus/Fable (旗舰) | 复杂推理、架构设计 |
| gpt-5.6-terra | Sonnet (中间) | 日常编码（默认） |
| gpt-5.6-luna | Haiku (轻量) | 快速问答、分类 |

### ccp-auth — 多机器 OAuth 轮转

多台机器共享一个 Codex Team 账号时，用此脚本在机器间传递 auth token：

```bash
ccp-auth              # 自动切换到下一台机器（推送+拉取）
ccp-auth <host>       # 指定目标机器
ccp-auth --get [host] # 只拉取不推送
ccp-auth --list       # 查看机器列表
ccp-auth --add <host> # 添加机器
```

首次运行会创建 `~/.codex/.ccp_hosts`，需要编辑填入你的 SSH 主机名。

### install-claude-codex.sh — 安装/更新 CLI

```bash
install-claude-codex.sh          # 安装/更新 Claude Code + Codex CLI
install-claude-codex.sh claude   # 只更新 Claude Code
install-claude-codex.sh codex    # 只更新 Codex
```

## 特性

- **守护监控**：代理崩溃后自动重启（递增退避，连续崩溃 10 次放弃）
- **多模型切换**：通过 `/model` 和 `/fast` 在 Claude Code 内切换模型
- **并发限制**：自动限制并行工具调用，避免 Codex 后端 rate limit
- **Auth 轮转**：多机器共享 Team 账号，自动推送归还 + 时间戳比较

## 认证

首次使用前需要完成 Codex OAuth 认证：

```bash
claude-code-proxy codex auth login
```

## License

MIT
