# AI 开发工作流

保存可重复使用的 AI 辅助产品开发提示词与工作流程，方便在新项目中调用和持续维护。

## 当前内容

### 提示词

- [项目建设提示词](prompts/project-init.md) 用于建立项目目录、产品事实文档、开发任务规格、工程规则和 Git 协作基础。

### 主工作流

- [用户故事、体验设计分析与优先级](workflows/product-ux-workflow.md) 与 AI 一起梳理用户故事，从产品经理和体验设计师两个视角分析需求，并讨论 P0–P2 优先级，确认后写入 `docs/facts/`。
- [技术选型与架构设计](workflows/technical-solution-workflow.md) 判断项目类型（交互 Demo、MVP、正式产品），用通俗语言讨论技术选型、整体架构和数据结构，确认后写入 `docs/facts/`。
- [开发里程碑规划](workflows/development-milestones-workflow.md) 根据优先级和技术依赖确定开发顺序，拆分成可验证的里程碑，确认后写入 `docs/Spec/milestones.md`。

### 辅助工作流（按需触发）

- [项目工程结构与 Git 协作审计](workflows/project-audit-workflow.md)：首次接入旧项目、Git/远端异常、重大工程迁移前，检查目录、工程文档、Git 历史、实验分支及 GitHub 同步。默认只读，输出证据与风险分级；修复须经用户授权。**不进行 UI/UX 设计规范或一般代码质量审查。**

```text
ai-dev-workflow/
├── README.md
├── prompts/
│   └── project-init.md
└── workflows/
    ├── product-ux-workflow.md
    ├── technical-solution-workflow.md
    ├── development-milestones-workflow.md
    └── project-audit-workflow.md
```

## 使用方法

建议按下面的顺序使用，每一步完成并经你确认后再进入下一步。

| 顺序 | 文件 | 目的 | 主要产出 |
|---|---|---|---|
| 1 | `prompts/project-init.md` | 建立项目目录与协作规则 | 目录结构、`AGENTS.md`、`docs/工程规则.md`、项目根目录 Git 仓库 |
| 2 | `workflows/product-ux-workflow.md` | 梳理用户故事、体验分析和优先级 | `docs/facts/user-stories.md`、按需 `docs/facts/ux-decisions.md` |
| 3 | `workflows/technical-solution-workflow.md` | 确定技术方案与架构 | `docs/facts/technical-solution.md`、按需 `docs/facts/database-schema.md` |
| 4 | `workflows/development-milestones-workflow.md` | 制定开发里程碑 | `docs/Spec/milestones.md` |

每一步的操作方式相同：

1. 打开对应文件，复制完整内容。
2. 在项目目录中启动 AI 编程工具，将内容发送给它。
3. 按提示逐步讨论并确认，查看生成或更新的文件，再进入下一步。

第 2–4 步依赖第 1 步建立的 `AGENTS.md` 和 `docs/` 目录，请先完成项目建设。这些主工作流都只负责讨论与确认，不会直接开始功能开发。

辅助审计**不属于主流程必经步骤**。已有项目首次接入标准规范、出现 Git/同步异常或计划重大结构调整时，可以在 Codex 打开项目根目录并发送：

> 请读取 ai-dev-workflow 仓库的 workflows/project-audit-workflow.md，对当前项目执行一次工程结构与 Git 协作审计。默认只读，只输出报告与修复建议，不要修改任何文件或 Git 历史。

简单日常任务或 A/B 方案切换只需轻量 Git 检查，无须每次执行完整审计。

其中的多 Agent 分工（产品经理、UX 研究员、UI 设计师、前端开发等）取决于所用工具是否已安装对应 Agent。不支持时，工作流会由主 Agent 按相同职责分阶段完成。

也可以在工具能够访问本仓库时发送以下指令。

> 请读取 ai-dev-workflow 仓库中的 prompts/project-init.md，按照其中的规范初始化当前项目。先检查已有文件，保留已有内容，复用职责相同的文件。完成后展示实际文件、目录结构以及本地 Git 和远端连接状态，等待我继续讨论产品。

## 项目建设提示词涵盖的内容

1. `docs/facts/` 保存已经确认的产品事实。
2. `docs/Spec/` 记录每次开发任务的规格和验收条件。
3. `docs/工程规则.md` 统一维护工程规则。
4. `src/` 存放应用源码；根目录 `.git/` 统一追踪源码、产品文档和协作规则。
5. `README.md` 与 `AGENTS.md` 提供人和 AI 的阅读入口。
6. Git 与远端仓库配置遵循实际状态和用户授权。

项目建设提示词中的目录结构用于初始化目标产品项目。本仓库用于保存提示词。新建产品项目采用根目录单一 Git 仓库，统一管理代码、`docs/` 与协作规则；`public/` 按技术栈决定是否创建。已存在的 `src/.git/` 嵌套仓库必须先保护历史和未提交改动，迁移前需用户确认。设计 A/B 方案时分别保留固定提交和实验分支，合并 `main` 与部署上线仍需用户授权。

## 内容来源与维护

`prompts/project-init.md` 源于「总结图片内容」对话整理的《项目建设提示词》，现根据后续决定调整为根目录单一 Git 仓库，保留六个职责章节。

后续根据实际使用反馈维护内容，通过 Git 提交记录变更。
