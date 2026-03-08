# OpenClaw 无限记忆系统 v1.0

基于分层存储架构的本地记忆存储系统，支持全文搜索、自动索引和团队协作。

## 功能特性

### 存储架构
- **core/** - 核心记忆（identity, soul, user）
- **daily/** - 每日日志
- **bank/** - 知识库
  - projects/ - 项目知识
  - people/ - 人物信息
  - concepts/ - 概念笔记
  - browsing/ - 浏览历史报告
- **archive/** - 归档数据（冷层压缩）

### CLI工具
| 命令 | 功能 |
|------|------|
| `claw init` | 初始化/重建索引 |
| `claw search <关键词>` | 全文搜索 |
| `claw list` | 列出文件 |
| `claw get <路径>` | 查看文件 |
| `claw index <文件>` | 索引文件 |
| `claw watch` | 启动文件监控 |
| `claw stats` | 查看统计 |
| `claw-migrate` | 数据迁移工具 |

### 自动化
- 文件变更自动索引（2秒防抖）
- 每日浏览历史分析（02:00）
- 每周进度报告（周五17:00）

## 产品研发组

6个AI代理角色，支持飞书协作：
- 📋 产品经理
- 🎨 UI/UX设计师
- 💻 前端开发
- ⚙️ 后端开发
- 🧪 测试工程师
- 🚀 运维工程师

## 安装

```bash
# 添加到 PATH
echo 'export PATH="/Users/agents/.openclaw/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# 验证安装
claw stats
```

## 配置

环境变量：`~/.openclaw/.env`

```bash
export OPENCLAW_MEMORY="/Users/agents/.openclaw/memory"
export OPENCLAW_INDEX="/Users/agents/.openclaw/.memory_index"
```

## 技术栈

- Node.js 22+ (内置 sqlite)
- SQLite + FTS5 全文索引
- FSEvents (macOS文件监控)
- 飞书 Bot API

## 状态

- **已完成**: ~80%
- **当前版本**: v1.0
- **最后更新**: 2026-03-09

## 许可证

MIT
