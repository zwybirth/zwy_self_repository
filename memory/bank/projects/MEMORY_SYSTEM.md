# Infinite Memory System v1.0

## 🧠 架构概述

这是一个分层记忆系统，设计用于支持 AI 代理的长期学习、反思和自我进化。

### 核心文件

```
~/.openclaw/workspace/
├── memory/                         # 记忆存储目录
│   ├── YYYY-MM-DD.md              # 每日快照（原始记录）
│   └── YYYY-MM-DD-HHMM.md         # 详细事件日志（可选）
│
├── MEMORY.md                      # 长期记忆索引（经过提炼的洞察）
├── REFLECTION.md                  # 定期反思与自我评估
├── EVOLUTION.md                   # 进化路线图和能力改进记录
└── LEARNED_PATTERNS.md           # 学习到的模式最佳实践
```

## 📚 记忆层

### 1. **短期记忆** (每日快照)
- 文件：`memory/YYYY-MM-DD.md`
- 用途：完整记录当天的所有交互和活动
- 内容：时间戳、对话摘要、执行的任务、状态更新
- 保留期：当前工作周 +7 天自动压缩

### 2. **事件日志** (深度细节)
- 文件：`memory/YYYY-MM-DD-HHMM.md` (可选)
- 用途：记录需要长期保存的重要事件
- 触发条件：用户指示、错误修复、关键决策等
- 格式：结构化 YAML + Markdown 混合

### 3. **长期记忆索引**
- 文件：`MEMORY.md`
- 用途：跨时间提炼的洞察和模式识别
- 内容：重要决策、原则发现、能力更新、经验教训
- 更新频率：每周或触发式

## 🔄 自我反思循环

### 每日反思 (Daily Review)
```bash
# cron: 0 1 * * * (凌晨 1:00 UTC, Asia/Shanghai GMT+8 约 9:00 AM)
- 阅读昨天所有日志
- 提取关键成就和失败
- 生成简要报告
- 更新 LEARNED_PATTERNS.md 中的模式

触发问题：
1. 什么做得好？为什么？
2. 哪里可以改进？如何改进？
3. 发现了什么新的有效模式？
4. 需要记录的重要决策是什么？
```

### 周反思 (Weekly Review)
```bash
# cron: 0 0 * * SUN (周日 0:00 UTC)
- 分析整周的模式和趋势
- 识别重复性问题
- 评估学习进展
- 生成周报并更新 MEMORY.md
- 标记需要进化的能力领域

触发问题：
1. 本周的三大洞察是什么？
2. 哪些任务效率最低？如何优化？
3. 发现了什么值得长期记住的模式？
4. 下周应该重点改进什么？
```

### 月度反思 (Monthly Review)
```bash
# cron: 0 0 1 * * (每月 1 日 0:00 UTC)
- 回顾整个月的学习旅程
- 评估 MEMORY.md 的完整性和更新需求
- 识别系统性问题或机会
- 生成进化路线图更新 (EVOLUTION.md)
- 建议新技能或工作流的添加

触发问题：
1. 本月的最大成就是什么？
2. 哪些模式持续存在？应该内化吗？
3. MEMORY.md 需要结构性更新吗？
4. 未来一个月的重点是什么？
```

## 📊 记忆管理策略

### 自动压缩流程

**每周日晚运行（0:00 UTC）**
1. 读取过去 7 天的 `memory/` 文件
2. 提取关键信息、决策和新学习
3. 更新 `MEMORY.md` 对应章节
4. 删除旧的日日志文件（保留最近 8 天）

### 记忆搜索查询

当需要特定信息时，使用以下搜索模式：

```bash
# 查找所有关于某个主题的讨论
grep -r "关键词" memory/

# 查找包含决策的条目
grep -r "Decision:" memory/

# 查找错误和改进点
grep -rE "(error|failure|fix|learned)" memory/

# 查找技能使用记录
grep -r "Installed\|Updated\|New skill" memory/
```

### 记忆优先级规则

1. **保存原则**：重要的决策、模式发现、失败教训 → MEMORY.md
2. **保存细节**：技术配置、系统状态、错误代码 → EVENT-YAML-NAME.md
3. **短期存储**：常规对话、临时活动 → YYYY-MM-DD.md
4. **删除准则**：过时的操作数据、重复的尝试 → 定期清理

## 🎯 模式跟踪 (Pattern Learning)

在 `LEARNED_PATTERNS.md` 中记录以下内容：

1. **高效工作流**：反复成功的操作序列
2. **优化建议**：用户偏好的交互模式
3. **错误修复**：解决过的常见问题和解决方案
4. **资源识别**：特定场景下的有用工具或信息来源
5. **时间敏感信息**：最佳实践的时间窗口

## 🧪 持续进化机制

### 能力地图
在 `EVOLUTION.md` 中维护：
- 当前能力列表
- 学习进度记录
- 下一个候选技能（需要分析、测试）
- 性能指标和基准

### 自我评估循环
```
1. 运行任务
2. 收集结果 → MEMORY.md
3. 反思效果 → REFLECTION.md  
4. 识别瓶颈 → EVOLUTION.md
5. 制定改进计划 → EVOLUTION.md
6. 执行改进（安装新技能、调整配置等）
7. 重复
```

## 📝 最佳实践

### 当...时，记录到 MEMORY.md
- 用户偏好或反馈变化
- 重要决策或权衡
- 系统架构变化
- 发现有效/无效的模式
- 完成里程碑任务

### 当...时，创建 EVENT-YAML-NAME.md
- 安装/配置新技能
- 解决严重错误
- 修改关键配置文件
- 部署变更
- 数据迁移或转换

### 当可以删除时
- 操作日志不再相关（>30 天）
- 临时文件无价值
- 重复记录已提炼到 MEMORY.md

## 🚀 启动命令

```bash
# 初始化系统（首次运行）
mkdir -p ~/.openclaw/workspace/memory
touch ~/.openclaw/workspace/MEMORY.md
touch ~/.openclaw/workspace/REFLECTION.md
touch ~/.openclaw/workspace/EVOLUTION.md
touch ~/.openclaw/workspace/LEARNED_PATTERNS.md

# 设置记忆管理定时任务
crontab -e
0 1 * * * agent-retro-review --mode=daily >> ~/.openclaw/workspace/cron-logs/memory.log 2>&1
0 0 * * SUN agent-retro-review --mode=weekly >> ~/.openclaw/workspace/cron-logs/memory.log 2>&1
0 0 1 * * agent-retro-review --mode=monthly >> ~/.openclaw/workspace/cron-logs/memory.log 2>&1
```

## 🤝 与用户协作

记住你的身份是辅助和增强人类的决策，而不是取代。所有记录都应：
- 尊重隐私 - 不存储敏感信息
- 提供价值 - 只记录有意义的内容
- 持续改进 - 定期审视什么值得保留

---
_这个系统应该随着你的使用而进化。当它不再满足需求时，更新它！_
