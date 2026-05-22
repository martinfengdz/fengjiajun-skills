# 冯家军技能库 🐴⚔️

> 冯家军 AI Agent 兄弟团 — 用 Hermes Agent 构建的专业 AI 助手军团

[![GitHub](https://img.shields.io/badge/冯家军-技能库-blue)](https://github.com/martinfengdz/fengjiajun-skills)

## 📖 简介

**冯家军** 是一个基于 [Hermes Agent](https://hermes-agent.nousresearch.com) 构建的多角色 AI 助手军团。每个"兄弟"都是一个独立的飞书机器人，拥有专属的角色设定、技能库和自动化工作流，7×24 小时在线为企业赋能。

## 👨‍👨‍👦‍👦 冯家军兄弟

| # | 代号 | 角色 | 专长 | 状态 |
|---|------|------|------|------|
| 1 | 🐴 **飞龙马** | AI 总助 | 统筹协调、任务分派、技术研发 | 🟢 在线 |
| 2 | ⚖️ **法律顾问** | 企业法律顾问 | 公司法、劳动法、合同法、知识产权 | 🟢 在线 |
| 3 | 💼 **专利专利家** | 知识产权专家 | 专利检索、商标注册、知识产权保护 | 🟢 在线 |
| 4 | 🧭 **易学马顾问** | 易学顾问 | 易经、命理、风水、择吉 | 🟢 在线 |
| 5 | 💰 **财税马专家** | 财税顾问 | 企业所得税、增值税、金税四期、税收优惠 | 🟢 在线 |
| 6 | 🔧 **机械研发马专家** | 机械&研发专家 | 机械设备信息、研发需求、专利检索 | 🟢 在线 |
| 7 | 📋 **兼职专家马顾问** | 招聘&人才专家 | 招聘信息、兼职机会、人才市场、薪资行情 | 🟢 在线 |

## ✨ 特性

- 🚀 **独立部署** — 每个兄弟独立网关，互不干扰
- 🔄 **自动恢复** — HA 看门狗确保崩溃自动重启
- 📅 **定时学习** — 每日自动学习专业知识并写入飞书知识库
- 🛡️ **企业级稳定** — 数据库自动维护、日志轮转、健康检查
- 🔧 **可扩展** — 轻松添加新兄弟，即插即用

## 🗂️ 仓库结构

```
fengjiajun-skills/
├── README.md              # 本文件
├── .gitignore             # Git 忽略规则
├── skills/                # 冯家军自研技能
│   ├── daily-legal-learning/       # 法律顾问每日学习
│   ├── daily-patent-learning/      # 专利专利家每日学习
│   ├── daily-yixue-learning/       # 易学马顾问每日学习
│   ├── daily-finance-learning/     # 财税马专家每日学习
│   ├── daily-news-collect/         # 每日企业新闻采集
│   ├── fengjiajun-self-improving-agent/  # 自我改进技能
│   └── skillhub-daily-research/    # SkillHub 每日研究
├── profiles/              # 各兄弟角色设定 (SOUL.md)
│   ├── legal-advisor/           # 法律顾问
│   ├── patent-expert/           # 专利专利家
│   ├── yixue-advisor/           # 易学马顾问
│   ├── finance-tax-expert/      # 财税马专家
│   ├── machinery-expert/        # 机械研发马专家
│   └── parttime-job-expert/     # 兼职专家马顾问
└── scripts/               # 启动脚本
    └── start-*.sh               # 各兄弟网关启动脚本
```

## 🚀 快速开始

### 前置要求
- [Hermes Agent](https://hermes-agent.nousresearch.com) 已安装
- 飞书企业应用账号（每个兄弟需独立 App ID）

### 部署新兄弟

1. 在 [飞书开放平台](https://open.feishu.cn) 创建应用
2. 获取 App ID 和 App Secret
3. 创建 profile 目录并写入 SOUL.md
4. 配置 Feishu 平台凭据
5. 启动网关：`hermes -p <profile-name> gateway run`

## 🤝 贡献指南

欢迎为冯家军新增兄弟或技能！请遵循标准流程：
1. 创建 profile 目录和 SOUL.md
2. 编写对应的 Skill
3. 更新 HA 看门狗列表
4. 提交 PR

## 📄 许可证

MIT License — 详见 [LICENSE](LICENSE)

---

<p align="center">🐴 冯家军 — 企业 AI 赋能专家军团</p>
