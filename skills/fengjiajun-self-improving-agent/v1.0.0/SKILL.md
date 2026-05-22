---
name: fengjiajun-self-improving-agent
description: "冯家军版自我改进技能 — 基于SkillHub Self-Improving Agent(V3.0.21)深度优化，适配Hermes Agent + Feishu Bitable + SQLite记忆系统。自动捕获经验教训、错误和纠正，实现持续自我进化。"
version: 1.0.0
author: 飞龙马
source: SkillHub学习（Self-Improving Agent by pskoett）
---

# 冯家军自我改进技能 (Fengjiajun Self-Improving Agent)

> 源自 SkillHub Top 1 技能 Self-Improving Agent (65.4万下载 ⭐4.5)
> 适配 Hermes Agent + 冯家军飞书知识管理体系

## 触发条件

以下情况自动触发记录：
- 命令或操作意外失败（非零退出码）
- 用户纠正了你的回答
- 用户请求了不存在的功能
- 外部API或工具调用失败
- 发现知识过时或不准确
- 发现更好的方法处理重复任务

## 架构：三层级记忆系统

```
┌─────────────────────────────────────────────────────────────┐
│ Tier 1 — 会话记忆（.learnings/ 原始日志）                    │
│ 每次会话自动生成，详细记录                                  │
├─────────────────────────────────────────────────────────────┤
│ Tier 2 — 工作区记忆（SKILL.md / MEMORY.md）                  │
│ 通用性强的学习内容，跨会话保留                              │
├─────────────────────────────────────────────────────────────┤
│ Tier 3 — 冯家军飞书知识库（Bitable）                          │
│ 经验教训升级为永久知识，全体Bot共享                         │
└─────────────────────────────────────────────────────────────┘
```

## 1. 结构化学习记录

### 文件结构（会话级，Tier 1）

```bash
.learnings/
├── LEARNINGS.md       # 纠正、洞察、最佳实践
├── ERRORS.md          # 失败、错误、异常
└── FEATURE_REQUESTS.md # 用户请求的功能
```

### 条目ID格式

```
LRN-YYYYMMDD-001  (学习/纠正)
ERR-YYYYMMDD-001  (错误)
FEAT-YYYYMMDD-001 (功能请求)
```

### 条目模板

```markdown
## [LRN-20260101-001] 描述摘要

- **优先级**: high | medium | low
- **状态**: pending | resolved | promoted
- **标签**: `#hermes` `#feishu` `#deployment`
- **来源**: 用户纠正 | 操作失败 | 自主发现

**详情**: 发生了什么，应该怎么做

**关联**: See Also: ERR-20260101-002
```

## 2. 升级管道 (Promotion Pipeline)

当学习内容确认有价值后，按以下规则升级：

### 升级规则

| 条件 | 升级目标 |
|------|---------|
| 项目特定技巧 | 保留在 .learnings/ |
| 工具使用方法 | 更新对应 SKILL.md |
| 通用行为准则 | 写入 MEMORY.md |
| 团队级知识 | 写入飞书知识库 Bitable |
| 代码级发现 | 创建或更新 SKILL |

### 自动升级触发器

- 同一 Pattern-Key 出现 **≥3次**
- 跨越 **≥2个不同任务**
- **30天内** 有活跃记录
→ 自动升级到 Tier 2/3

## 3. 周期性复核流程

### 每日回顾（可配置cron）

```bash
# 待处理项统计
grep -c "Status.*pending" .learnings/*.md 2>/dev/null

# 高优先级列表
grep -B3 "Priority.*high" .learnings/*.md 2>/dev/null | grep "^##"
```

### 每周知识整理

- 检查 .learnings/ 中待处理项
- 评估哪些应升级到永久记忆
- 清理过期/已解决条目（存档删除前保留7天）

## 4. Hermes 集成

### 使用 Hermes Skill 持久化

```python
# 将学习升级为永久记忆
from hermes_tools import memory
memory(action='add', target='memory', content='经验总结内容')

# 将学习升级为Skill
skill_manage(action='patch', name='existing-skill',
    old_string='旧内容', new_string='新内容')
```

### 写入飞书知识库

```python
# 团队级知识写入Bitable
# 使用 feishu-bitable-automation skill
```

## 5. 安全性规则

- ❌ 禁止记录密钥、Token、密码、环境变量
- ❌ 禁止记录完整配置文件
- ✅ 优先使用摘要和截断版本
- ✅ 秘钥用 `credential_ref` 引用，不存明文

## 6. 首次初始化

```bash
# 创建 .learnings/ 目录（如不存在）
mkdir -p .learnings

# 初始化LEARNINGS.md
cat > .learnings/LEARNINGS.md << 'EOF'
# Learnings

纠正、洞察和知识缺口，在开发过程中捕获。

**分类**: correction | insight | knowledge_gap | best_practice

---
EOF

# 初始化ERRORS.md
cat > .learnings/ERRORS.md << 'EOF'
# Errors

命令失败和集成错误。

---
EOF

# 初始化FEATURE_REQUESTS.md
cat > .learnings/FEATURE_REQUESTS.md << 'EOF'
# Feature Requests

用户请求的功能。

---
EOF
```

## 版本历史

| 版本 | 日期 | 变更说明 |
|------|------|---------|
| 1.0.0 | 2026-05-22 | 初始发布。基于 SkillHub Self-Improving Agent V3.0.21 优化，适配冯家军 Hermes Agent + Feishu Bitable 体系 |
