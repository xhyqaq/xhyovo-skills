# xhyovo 调研 01：著作与系统性长文

> 维度目标：找出 xhyovo 反复表达的核心论点、自创结构和长期稳定偏好。
> 当前结论：公开“著作”不多，最像系统性文本的是 GitHub profile README、多个开源仓库 README、B 站主页签名。

## 一手来源

### 1. B 站主页签名
- 来源：https://space.bilibili.com/152686439
- 辅助 API：https://api.bilibili.com/x/web-interface/card?mid=152686439
- 可信度：高
- 关键信号：
  - 签名为「技术需要沉淀，社区会员：https://code.xhyovo.cn/」
  - 这是他最稳定、最短的一句话价值宣言。
- 初步判断：
  - 他把“技术”理解为需要长期积累的东西，不是短线热点。
  - 内容生产和社区经营并不是分离的，主页签名直接把技术观和社区入口绑在一起。

### 2. GitHub Profile README
- 来源：https://raw.githubusercontent.com/xhyqaq/xhyqaq/master/README.md
- 可信度：高
- 关键原文：
  - `I'm currently exploring AI application projects`
  - `Ask me about backend development and software engineering`
  - `Bilibili - Sharing technical tutorials and insights`
- 关键信号：
  - 自我定位仍是 backend engineer，而不是纯内容博主。
  - AI 对他来说是“正在探索”的方向，不是把旧身份完全替换掉。
  - B 站定位是“technical tutorials and insights”，仍然是知识型内容，不是单纯资讯搬运。

### 3. Superpowers Plus README
- 来源：https://raw.githubusercontent.com/xhyqaq/superpowers-plus/main/README.md
- 可信度：高
- 关键信号：
  - 高频结构词：`design → plan → execute → verify`
  - 明确强调：`It emphasizes true red/green TDD, YAGNI, and DRY.`
  - 强调“自动触发 skill”“统一执行入口”“文档先行”“流程纪律”
- 初步判断：
  - 他不是只想做工具，而是想把“工程过程”产品化。
  - 相比单点脚本，他更在意把 workflow 变成稳定的可复用制度。
  - 这是一种明显的“方法论开源”倾向。

### 4. Agentic Delivery README
- 来源：https://raw.githubusercontent.com/xhyqaq/agentic-delivery/main/README.md
- 可信度：高
- 关键信号：
  - `main agent orchestrates and subagents execute`
  - `Document-Driven Development`
  - `Review Quality Gates`
- 初步判断：
  - 他对 agent 的理解不是魔法，而是分工、文档、质量门禁。
  - 这是典型的“把复杂系统拆成受控流水线”的工程脑。

### 5. Software Delivery Orchestrator README
- 来源：https://raw.githubusercontent.com/xhyqaq/software-delivery-orchestrator/main/README.md
- 可信度：高
- 关键信号：
  - `The goal is not “write code faster.” The goal is “ship changes with less ambiguity, less drift, and better review discipline.”`
  - 强调 requirement challenge、canonical spec、small slices、review loop。
- 初步判断：
  - 他把速度视为副产物，把“少歧义、少漂移、可审计”视为主目标。
  - 这说明他对工程失败的主要诊断是：不是不会写，而是流程失控。

### 6. codex-auto README
- 来源：https://raw.githubusercontent.com/xhyqaq/codex-auto/master/README.md
- 可信度：高
- 关键信号：
  - 明确解决“额度耗尽后自动切换账号”的具体痛点。
  - README 组织结构非常实用：前提条件 → 安装 → 使用 → 工作原理 → 注意事项。
- 初步判断：
  - 他偏好把模糊的使用摩擦变成明确的自动化工具。
  - “无需手动干预”是高频目标，说明他重视连续工作流。

### 7. screenshot-plat README
- 来源：https://raw.githubusercontent.com/xhyqaq/screenshot-plat/main/README.md
- 可信度：高
- 关键信号：
  - 项目是“远程截屏 + 多模态识别”双模块，强调模块分离、协议简洁、单二进制运行。
  - README 详细到协议、端口、环境变量、常见问题。
- 初步判断：
  - 他偏爱“功能拆分清楚 + 运行路径清楚”的工程表达。
  - 对接 LLM/多模态时，他仍然先谈协议和部署，而不是先谈愿景。

### 8. 文件收集平台 README
- 来源：https://raw.githubusercontent.com/xhyqaq/Document-collection-platform/master/README.md
- 可信度：高
- 关键信号：
  - 明确写出“已稳定运行半年，以供90人使用”。
  - 大量篇幅在讲真实业务功能、权限、定时任务、云存储、日志记录。
  - 还保留了对自己旧代码的反思：`和我现在编码能力差的太多`
- 初步判断：
  - 他重视“真实跑起来”的工程证据。
  - 愿意公开承认历史实现的粗糙，这种自我校正信号很强。

### 9. 《我决定把我写的文件收集平台开源啦~》自动转写文本
- 来源：
  - 视频：https://www.bilibili.com/video/BV1RM411L7yA/
  - 研究过程中使用了公开视频转写样本；发布版不附原文
- 可信度：中高
- 关键信号：
  - 他明确交代项目起源来自“学生收作业”的真实痛点。
  - 明确说平台“稳定运行半年”“供本班以及其他班共 90 个人使用”。
  - 视频里会逐项讲团队隔离、云端存储、定时任务、日志、在线预览。
  - 同时又会承认：这是去年开发的项目，现在回头看代码拓展有困难。
- 初步判断：
  - 他对“真实使用场景”的执念是稳定的，不是事后包装。
  - 他愿意把功能、限制、可拓展点一起公开。

## 反复出现的核心论点候选

以下条目是“候选心智模型池”，后续需和决策/表达/时间线交叉验证。

### 候选 A：技术是沉淀出来的，不是追热点追出来的
- 证据：
  - B 站签名直接写「技术需要沉淀」。
  - GitHub profile 仍然保留 backend/software engineering 身份，而不是完全 AI 化包装。
  - 多个 README 都偏重流程、细节和可运行性，而不是概念宣传。
  - 开源平台视频里明确承认旧项目的代码能力阶段性不足。
- 生成力：强
- 排他性：中

### 候选 B：工程的关键不是会不会写，而是流程有没有被制度化
- 证据：
  - `design → plan → execute → verify`
  - `Document-Driven Development`
  - `Review Quality Gates`
  - `ship changes with less ambiguity, less drift`
- 生成力：强
- 排他性：强

### 候选 C：工具的价值在于消除重复操作、保持连续工作流
- 证据：
  - codex-auto 解决账号切换。
  - scan-disk 解决磁盘扫描与目录钻取。
  - screenshot-plat 解决远程截屏+识别这一类具体工作流。
  - 文件收集平台直接解决班级收作业的低效流程。
- 生成力：强
- 排他性：中

### 候选 D：内容不是单独的媒体业务，而是工程社区和产品分发的一部分
- 证据：
  - B 站签名直接导向社区。
  - GitHub profile 同时放 B 站和社区。
  - 公开视频标题和 repo 节奏都围绕“教学 + 工具 + 社区”形成闭环。
- 生成力：中
- 排他性：中

## 自创术语 / 高频结构

### 高频结构词
- `design / plan / execute / verify`
- `workflow`
- `review`
- `TDD`
- `YAGNI`
- `subagent`
- `自动`
- `无需手动干预`

### 值得关注的半自创表达
- `技术需要沉淀`
- `main agent orchestrates, subagents execute`
- `less ambiguity, less drift`

## 智识谱系线索

- 明显吸收了欧美 agentic workflow / superpowers 体系，但做了本地化改造。
- 对工程过程的关注点更像“后端工程师 + 工具作者”的谱系，而不是纯产品经理或纯研究员。
- 兼用中英双语写 README，说明目标受众不只限中文社区。

## 信息缺口

- 没拿到书籍、长文专栏、系统性博客系列。
- 暂时无法确认他是否有固定 newsletter、公众号或长篇专栏。
- “著作维度”目前主要由 README 和主页文本代理，覆盖面有限。

## 当前小结

xhyovo 的系统性表达集中体现为三件事：

1. 技术不是表演，而是积累。
2. 工程不是凭感觉，而是流程制度化。
3. 工具要直接消掉真实摩擦，而不是只做概念演示。
