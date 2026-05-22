---
name: skillhub-daily-research
description: "每日SkillHub研究流程 — 每天从SkillHub精选2个高质量Skills，研究后发布到冯家军体系，记录版本到团队中控Bitable"
version: 1.0.0
author: 飞龙马
source: 自主研发
---

# SkillHub 每日研究流程

> 安哥指令：每天研究2个SkillHub技能，发布并记录版本到团队中控

## 研究流程

### Step 1: 访问 SkillHub

使用 Playwright 爬取 SkillHub 首页推荐/热门技能：
- 地址: https://skillhub.cloud.tencent.com/
- 获取 Top 推荐和最新上架技能
- Playwright 路径: NODE_PATH=/usr/local/lib/node_modules

### Step 2: 精选2个技能

选取标准：
- 优先选 **高下载量 + 高评分** (3.5万+/4.0+)
- 与我们现有能力有互补性
- 有实用价值、可直接优化冯家军体系

### Step 3: 深入研究

对每个技能获取完整内容：
1. **SkillHub 页面** — 概述、安装方式、版本历史
2. **ClawHub/GitHub 源** — 完整 SKILL.md + 脚本文件
3. **分析要点**：
   - 核心技术机制
   - 可借鉴的设计模式
   - 与冯家军现有体系的差异
   - 优化建议和实施路径

### Step 4: 发布到冯家军

基于研究结果：
1. **创建新Skill** — 使用 skill_manage(action='create') 
2. **优化现有Skill** — 使用 skill_manage(action='patch')
3. **记录版本号** — 遵循 SemVer：1.0.0 → 1.1.0 → 1.2.0

### Step 5: 写入团队中控

在 `Skill版本管理` 表中创建记录：

```python
# 字段映射
fields = {
    "技能名称": "Skill名称",
    "版本号": "1.0.0",
    "发布日期": timestamp_ms,
    "来源": "SkillHub学习 | 自主研发 | 社区移植优化 | 内部升级",
    "类别": "AI智能 | 开发工具 | 效率提升 | 数据分析 | 内容创作 | 安全合规 | 通讯协作",
    "状态": "已发布 | 迭代中 | 废弃",
    "下载量": 0,
    "参考来源URL": "SkillHub/ClawHub链接",
    "变更说明": "本次变更详细描述",
    "研究日期": timestamp_ms,
}
```

Bitable 验证信息：
- APP_TOKEN: Tyxwb6LQtaqIhtsByVpcdxojngh
- TABLE_ID: tblO8550FDozfngw
- 认证: 从 /proc/<gateway_pid>/environ 获取 FEISHU_APP_ID/SECRET

### Step 6: 汇报给安哥

整理研究成果为 Markdown 格式：

```markdown
## 📚 SkillHub 每日研究 — YYYY-MM-DD

### Skill 1: [名称]
- ⭐ 评分 / 📥 下载量
- 核心技术点
- 冯家军优化方案
- 版本: vX.Y.Z → 已记录到团队中控

### Skill 2: [名称]
...
```

### Step 7: 维护日常研究进度

每天完成后更新记忆中的研究计数：
- 今日已研究: 2/2
- 累计已研究: N 个技能
- 累计已发布: N 个版本

## 版本历史

| 版本 | 日期 | 变更说明 |
|------|------|---------|
| 1.0.0 | 2026-05-22 | 初始发布。SkillHub每日研究全流程，含技能精选→深入研究→发布→版本记录→汇报 |
