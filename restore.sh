#!/bin/bash
# OpenClaw 自动恢复脚本

set -e

RESTORE_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$RESTORE_DIR/.openclaw"

echo "🔄 OpenClaw 恢复脚本"
echo "===================="

# 1. 检查 OpenClaw 是否已安装
if ! command -v openclaw &> /dev/null; then
    echo "⚠️  OpenClaw 未安装，开始安装..."
    if command -v npm &> /dev/null; then
        npm install -g openclaw
    else
        echo "❌ 请先安装 Node.js 和 npm"
        exit 1
    fi
else
    echo "✅ OpenClaw 已安装: $(openclaw --version)"
fi

# 2. 备份现有配置（如果存在）
if [ -d "$HOME/.openclaw" ]; then
    BACKUP_TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    echo "📦 备份现有配置到 ~/.openclaw.backup.$BACKUP_TIMESTAMP"
    cp -r "$HOME/.openclaw" "$HOME/.openclaw.backup.$BACKUP_TIMESTAMP"
fi

# 3. 恢复配置
echo "📂 恢复配置文件..."
mkdir -p "$HOME/.openclaw"
cp "$BACKUP_DIR/openclaw.json" "$HOME/.openclaw/" 2>/dev/null || echo "⚠️  openclaw.json 不存在"

# 恢复 workspace
if [ -d "$BACKUP_DIR/workspace" ]; then
    mkdir -p "$HOME/.openclaw/workspace"
    cp -r "$BACKUP_DIR/workspace/"* "$HOME/.openclaw/workspace/" 2>/dev/null || true
    echo "✅ workspace 已恢复"
fi

# 恢复 extensions
if [ -d "$BACKUP_DIR/extensions" ]; then
    mkdir -p "$HOME/.openclaw/extensions"
    cp -r "$BACKUP_DIR/extensions/"* "$HOME/.openclaw/extensions/" 2>/dev/null || true
    echo "✅ extensions 已恢复"
fi

# 4. 修复路径（macOS/Linux 通用）
echo "🔧 修复路径配置..."
if [ -f "$HOME/.openclaw/openclaw.json" ]; then
    # 根据系统调整路径
    OS_TYPE=$(uname -s)
    if [ "$OS_TYPE" = "Darwin" ]; then
        # macOS - 使用 BSD sed
        sed -i '' "s|/home/[^/]*|$HOME|g" "$HOME/.openclaw/openclaw.json" 2>/dev/null || true
    else
        # Linux
        sed -i "s|/home/[^/]*|$HOME|g" "$HOME/.openclaw/openclaw.json" 2>/dev/null || true
    fi
    echo "✅ 路径已修复为: $HOME"
fi

# 5. 重启 Gateway
echo "🚀 重启 OpenClaw Gateway..."
if openclaw gateway restart 2>/dev/null; then
    echo "✅ Gateway 已重启"
else
    echo "⚠️  Gateway 重启失败，请手动运行: openclaw gateway restart"
fi

echo ""
echo "🎉 恢复完成！"
echo "===================="
echo "配置目录: $HOME/.openclaw"
echo ""
echo "验证安装:"
echo "  openclaw status"
echo "  openclaw gateway status"
