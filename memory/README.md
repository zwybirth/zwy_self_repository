# 🧠 OpenClaw 无限记忆存储系统 v1.0

基于 `/Users/agents/memoryUpgrade.md` 蓝图实现的本地记忆存储系统。

## 架构概览

```
/Users/agents/.openclaw/
├── memory/                 # 规范存储层（人类可读的 Markdown）
│   ├── core/              # 核心记忆（identity, preferences）
│   ├── daily/             # 每日日志
│   ├── bank/              # 知识库
│   │   ├── projects/      # 项目知识
│   │   ├── people/        # 人物信息
│   │   └── concepts/      # 概念/笔记
│   └── archive/           # 归档数据
│       └── cold/          # 冷层（压缩打包）
├── .memory_index/         # 派生索引层（隐藏目录）
│   ├── index.db           # SQLite 索引数据库
│   └── backups/           # 索引备份
└── bin/
    ├── claw               # 主 CLI 工具
    └── claw-tiering       # 分层管理脚本
```

## 快速开始

### 1. 添加到 PATH

```bash
# 添加到 ~/.zshrc 或 ~/.bashrc
export PATH="/Users/agents/.openclaw/bin:$PATH"
export OPENCLAW_MEMORY="/Users/agents/.openclaw/memory"
export OPENCLAW_INDEX="/Users/agents/.openclaw/.memory_index"
```

### 2. 基本命令

```bash
# 初始化/重建索引
claw init

# 全文搜索
claw search "关键词"

# 查看文件内容
claw get daily/2026-03-08.md

# 列出所有文件
claw list
claw list --tier hot      # 仅热层

# 查看统计
claw stats

# 启动文件监控（自动索引）
claw watch
```

### 3. Launchd 服务

已配置两个后台服务：

```bash
# 文件监控（实时索引）
launchctl load ~/Library/LaunchAgents/com.openclaw.watch.plist

# 自动分层（每天凌晨 3 点执行）
launchctl load ~/Library/LaunchAgents/com.openclaw.tiering.plist

# 查看状态
launchctl list | grep openclaw
```

## 特性

- ✅ **规范存储层**: Markdown 格式，人类可读，便于版本控制
- ✅ **SQLite 全文索引**: 基于 FTS5 的快速检索
- ✅ **智能分块**: 按 Markdown 标题自动分块
- ✅ **三层存储**: 热层（7天）、温层（APFS压缩）、冷层（tar.zst打包）
- ✅ **文件监控**: 实时监听文件变化并更新索引
- ✅ **增量更新**: 基于 SHA-256 哈希，仅索引变更文件

## 与现有记忆系统集成

新系统与 OpenClaw 现有记忆文件共存：

- `memory/core/` ← 从 `workspace/SOUL.md`, `IDENTITY.md`, `USER.md` 同步
- `memory/daily/` ← 从 `workspace/memory/YYYY-MM-DD.md` 同步
- `memory/bank/` ← 新的知识库，可手动或自动填充

## 待实现（Phase 2）

- [ ] Spotlight 导入器（.mdimporter）
- [ ] Finder 快速预览插件
- [ ] 向量索引（sqlite-vec）支持语义搜索
- [ ] 记忆压缩/摘要（基于 LLM）
- [ ] 跨文件关联和图谱可视化

## 数据安全

- 所有数据存储在本地 `~/.openclaw/`
- 建议将 `~/.openclaw/` 加入 Time Machine 备份
- 索引数据库定期备份至 `.memory_index/backups/`

---

*系统基于 agent-retro 技能蓝图实现 | 版本 1.0 | 2026-03-08*
