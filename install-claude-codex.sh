#!/bin/bash
# install-claude-codex.sh - 安装/更新 Claude Code 和 Codex CLI 到最新版本
# 用法: install-claude-codex.sh [claude|codex|all]
#       默认: all

set -e

TARGET="${1:-all}"

install_claude() {
    echo "📥 更新 Claude Code..."

    # 方式1: 如果有原生安装，用原生更新
    if [ -d ~/.local/share/claude ]; then
        echo "   使用原生更新方式..."
        # 原生安装会自动更新，这里强制重装
        curl -fsSL https://claude.ai/install.sh | sh
    else
        # 方式2: npm 全局安装
        echo "   使用 npm 安装..."
        rm -rf ~/.npm-global/lib/node_modules/@anthropic-ai/claude-code 2>/dev/null || true
        rm -rf ~/.npm-global/lib/node_modules/@anthropic-ai/.claude-code-* 2>/dev/null || true
        npm install -g @anthropic-ai/claude-code@latest
    fi

    echo "✅ Claude Code: $(claude --version 2>/dev/null || echo '安装失败')"
}

install_codex() {
    echo "📥 更新 Codex..."
    rm -rf ~/.npm-global/lib/node_modules/@openai/codex 2>/dev/null || true
    rm -rf ~/.npm-global/lib/node_modules/@openai/.codex-* 2>/dev/null || true
    npm install -g @openai/codex@latest
    echo "✅ Codex: $(codex --version 2>/dev/null || echo '安装失败')"
}

echo "🚀 开始安装/更新 CLI 工具..."
echo ""

case "$TARGET" in
    claude)
        install_claude
        ;;
    codex)
        install_codex
        ;;
    all|*)
        install_claude
        echo ""
        install_codex
        ;;
esac

echo ""
echo "🎉 完成！"
