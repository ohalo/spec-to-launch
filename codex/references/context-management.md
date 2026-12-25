# 项目上下文初始化与持续维护

借鉴 HAFW 的持久化上下文机制，让每次会话从同一份项目知识出发。**按规模裁剪，不预建空维度，不为小项目制造文档负担。**

## 阶段 0：初始化

1. **轻量档**：只建 `docs/state.md`（极简：项目名、档位、当前阶段、下一步），不建 `docs/context/`。
2. **新项目（标准/完整档）**：建 `docs/state.md` 与 `docs/context/index.md`（用 `assets/context-index-template.md` 起头），记录拟定技术栈、平台形态与关键约束；其余维度等实际出现内容时再建。
3. **已有项目（标准/完整档）**：先探测 `package.json`、`pom.xml`、`build.gradle`、`requirements.txt`、`pyproject.toml`、`go.mod`、`Cargo.toml`、`Dockerfile` 等，识别语言、构建工具、依赖与测试框架；扫描源码目录、配置文件、测试文件、已有文档与 API/数据模型线索，再按需建立 `architecture.md`、`api.md`、`data-models.md`、`coding-style.md`、`project-structure.md`。**不提取密码、密钥等敏感信息，不为空维度编造内容。**
4. **维护时间线**：在 `docs/context/index.md` 或 `docs/state.md` 追加关键决策与变更记录（日期、决策、理由），便于回溯。

## 开发过程中的上下文维护

- 只在架构、接口、数据模型、编码规范或技术栈**实际发生变化**时更新对应维度与 `docs/state.md`；每阶段例行同步状态表即可，不必全量重写上下文。
- 对已有项目做增量开发时，先执行上下文扫描再进入阶段 1；不得基于过时上下文做影响分析。
- 发现上下文与代码不一致时，先标注「待核实」，核实后更新，不默默忽略。

## 迁移与复用

- 导出：把 `docs/context/` 与 `docs/state.md` 打包或复制到目标位置，供跨会话/跨项目复用。
- 导入：先核对项目名称、技术栈与产物路径，再合并进当前工作区，避免覆盖已有产物。
