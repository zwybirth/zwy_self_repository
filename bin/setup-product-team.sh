#!/bin/bash
# 产品研发组 - 团队配置脚本
# 创建6个角色代理并配置协作机制

echo "🚀 创建『产品研发组』..."

# 确保环境变量已加载
source ~/.zshrc 2>/dev/null || source ~/.openclaw/.env

# 创建团队工作目录
mkdir -p ~/.openclaw/workspace/product-team/{backlog,sprints,docs,reviews,deployments}
mkdir -p ~/.openclaw/workspace/product-team/kanban/{todo,in-progress,testing,deploy,done}
mkdir -p ~/.openclaw/agents/product-team

echo "✅ 团队目录结构已创建"
