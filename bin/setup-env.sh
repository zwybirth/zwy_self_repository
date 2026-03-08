#!/usr/bin/env bash
# OpenClaw 记忆系统环境配置脚本

echo "🧠 配置 OpenClaw 无限记忆系统..."

# 添加到 shell 配置
SHELL_RC="$HOME/.zshrc"
if [ -f "$HOME/.bashrc" ] && [ "$SHELL" = "/bin/bash" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

# 检查是否已配置
if grep -q "OPENCLAW_MEMORY" "$SHELL_RC" 2>/dev/null; then
    echo "⚠️  环境变量已存在，跳过"
else
    echo "" >> "$SHELL_RC"
    echo "# OpenClaw 无限记忆系统" >> "$SHELL_RC"
    echo 'export PATH="/Users/agents/.openclaw/bin:$PATH"' >> "$SHELL_RC"
    echo 'export OPENCLAW_MEMORY="/Users/agents/.openclaw/memory"' >> "$SHELL_RC"
    echo 'export OPENCLAW_INDEX="/Users/agents/.openclaw/.memory_index"' >> "$SHELL_RC"
    echo "✅ 环境变量已添加到 $SHELL_RC"
fi

# 创建 LaunchAgents 目录
mkdir -p ~/Library/LaunchAgents

# 复制并加载 Launchd 服务
cp /Users/agents/.openclaw/launchd/*.plist ~/Library/LaunchAgents/

# 加载服务
echo "🚀 加载后台服务..."
launchctl load ~/Library/LaunchAgents/com.openclaw.watch.plist 2>/dev/null || launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.openclaw.watch.plist
launchctl load ~/Library/LaunchAgents/com.openclaw.tiering.plist 2>/dev/null || launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.openclaw.tiering.plist

echo ""
echo "✅ 配置完成！"
echo ""
echo "请运行以下命令使环境变量生效："
echo "  source $SHELL_RC"
echo ""
echo "可用命令："
echo "  claw init          - 初始化/重建索引"
echo "  claw search <词>   - 搜索记忆"
echo "  claw list          - 列出文件"
echo "  claw stats         - 查看统计"
echo "  claw get <路径>    - 查看文件"
echo ""
echo "后台服务："
echo "  com.openclaw.watch    - 文件监控（实时索引）"
echo "  com.openclaw.tiering  - 自动分层（每天3点）"
