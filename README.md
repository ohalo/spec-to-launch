# spec-to-launch

从一句话需求到可访问产品的全流程交付工作流：需求澄清 → 可编辑设计与演示定稿 → 技术设计与实现计划 → TDD 开发 → 白盒/黑盒测试 → 部署发布与运维检查。

> **一句话原则：流程为交付服务，不为文档服务。** 任何产物只有在会影响下一步决策或支持中断恢复时才写；能并行就不串行；能合并确认就不多轮往返；能用 50 行解决就不用 200 行。

## 核心骨架

- **设计先于开发，演示必须过用户确认**：未经定稿确认不写产品代码、不搭脚手架、不装依赖。
- **主题锚定与反模板化**：设计从已确认规格的主题/受众/职责生长，先做独特性自审，避免千篇一律的 AI 模板界面。
- **显式假设与最小外科实现**：假设入台账、歧义上浮、困惑即停；只写当前需求所需的最小代码，diff 逐行可追溯。
- **本地红绿、统一全量测试**：阶段 5 每任务先写失败测试→最小实现→只跑本任务测试确认转绿；全部开发任务完成且代码审查通过后，在阶段 6 一次性执行完整套件、质量扫描、设计一致性与黑盒逐条 AC 验证。测试依据已确认的验收标准，不因测试失败而改写 AC。
- **证据先于结论**：无本次运行的命令输出或真实操作证据，不得宣称「通过」「已修复」「完成」。
- **上线前需用户点头**，交付后做一次轻量复盘，让流程随实战进化。

## 能力来源

| 来源 | 取（保留并强化） | 去（不照搬） |
|---|---|---|
| 自身核心 | 可编辑设计稿 + 用户演示定稿关卡、发布上线闭环、中文生态能力路由 | — |
| superpowers | 一次只问一个会改变构建内容的问题、方案对比、规模分级、TDD、系统化调试四阶段、代码审查、完成前验证 | 测试前代码一律删除重来的教条、所有任务一律串行、强制 worktree |
| HAFW | 持久化项目上下文、已有项目影响分析、阶段检查点与状态机、版本与回滚预案、发布后检查 | 6 维上下文全量预建、为空维度编造内容、重运维模板、小项目质量评分门槛、先写代码后补测试 |
| andrej-karpathy-skills | 显式假设与歧义上浮、更简方案主动反对、困惑即停；最小实现；外科改动与 diff 可追溯；命令式目标转为可验证目标 | 四载体逐字重复、推广与安装说明、语言绑定的长篇反例、脱离规模分级的「一律保守」 |
| anthropics/skills | `frontend-design` 的主题锚定、两遍法设计计划与独特性自审、反模板清单、排版/结构/动效/质量地板、界面文案规则；`web-artifacts-builder` 反 AI slop 条；`webapp-testing` 侦察后行动与视口纪律 | `canvas-design` 艺术宣言、`algorithmic-art` p5.js 模板、`brand-guidelines` 专属品牌色、`theme-factory` 固定主题库、`web-artifacts-builder` 栈绑定与脚本、与 TDD 冲突的「避免前置测试」 |

## 流程总览

| 阶段 | 主要产物 | 人工关卡 |
|---|---|---|
| 0 上下文初始化（前置） | `docs/state.md`、按需 `docs/context/` | 自动 |
| 1 需求澄清 | `docs/spec.md`、`docs/impact.md`（按需） | 用户确认规格 |
| 2 设计方案 | 可编辑设计稿 + `docs/design-brief.md` | 内部 |
| 3 演示确认 | 设计演示 + 修改记录 | **用户确认定稿** |
| 4 技术设计与实现计划 | `docs/tech-design.md`（按需）、`docs/plan.md` | 完整档单独确认；标准档随定稿合并确认 |
| 5 开发实现 | 代码 + 每任务本地红绿记录 + 审查记录 | 全部任务完成、审查 Blocker/Critical 清零 |
| 6 统一测试（白盒 + 黑盒） | `docs/test-report.md` | 全部 AC 通过且证据新鲜 |
| 7 部署发布 | 构建/发布记录、在线链接、`docs/delivery.md` | **用户确认上线** |

支持按阶段单独调用与中断恢复：按 `docs/state.md` 核对上游检查点，从第一个缺失或未确认的阶段继续，不重复已完成工作。

### 规模分级

| 档位 | 适用 | 关卡 |
|---|---|---|
| 轻量 | 单文件/单页小工具、改动可一条消息展示 | 方案确认、上线确认；对话内完成假设声明与设计自审 |
| 标准（默认） | 单个应用或中等功能，网页/小程序/工作台等 | 规格确认、设计定稿（附计划摘要）、上线确认 |
| 完整 | 已有系统集成、多端/数据库/生产服务 | 规格确认、设计定稿、计划确认、上线确认；质量评分、覆盖率门槛与回滚预案 |

进入阶段 1 时按顺序判定档位并记录在 `docs/state.md`；任务中途变大时停下说明并升级档位。完整硬规则（13 条）、关卡汇报格式与需求变更联动见 [SKILL.md](SKILL.md)。

## 目录结构

```
.
├── SKILL.md                 # WorkBuddy 版主入口（唯一事实源根目录）
├── codex/
│   └── SKILL.md             # Codex 适配版主入口（不依赖 WorkBuddy 专属工具）
├── references/              # 共享执行细则与设计工艺
│   ├── brainstorming-rules.md
│   ├── context-management.md
│   ├── engineering-discipline.md
│   ├── karpathy-guardrails.md
│   ├── design-craft.md
│   ├── workflow-detail.md
│   └── testing-checklist.md
├── assets/                  # 共享产物模板
│   ├── context-index-template.md
│   ├── state-template.md
│   ├── spec-template.md
│   ├── impact-template.md
│   ├── design-brief-template.md
│   ├── tech-design-template.md
│   ├── plan-template.md
│   └── test-report-template.md
└── scripts/sync.sh          # 同步到本机安装路径
```

`codex/references/` 与 `codex/assets/` 由 `scripts/sync.sh` 从根目录自动同步，保持两个变体的细则与模板一致。

## 安装与同步

本仓库根目录是 WorkBuddy 版，`codex/` 是 Codex 适配版。克隆后运行同步脚本即可安装到本机两处技能目录：

```bash
git clone https://github.com/ohalo/spec-to-launch.git
cd spec-to-launch
bash scripts/sync.sh
```

脚本会先同步根目录 `references/` 与 `assets/` 到 `codex/`，再分发到：

- WorkBuddy：`~/.workbuddy/skills/spec-to-launch`（根目录版）
- Codex：`~/.agents/skills/spec-to-launch`（`codex/` 版）

手动安装也可直接把对应目录复制到上述路径。

## 维护约定

1. 本仓库是唯一事实源；**改仓库，不直接改本机安装副本**。
2. 共享的 `references/` 与 `assets/` 只维护根目录一份，由 `scripts/sync.sh` 同步到 `codex/`。
3. 修改后运行 `bash scripts/sync.sh`，并用 `diff` 校验仓库与两处安装副本一致。
4. 交付复盘中同类摩擦出现两次以上时，提议修订本 skill 并同步各安装副本。

## 来源

- [superpowers](https://github.com/obra/superpowers) · HAFW · [andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) · [anthropics/skills](https://github.com/anthropics/skills)
