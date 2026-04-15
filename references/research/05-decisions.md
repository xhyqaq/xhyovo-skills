# xhyovo 调研 05：重大决策与行动记录

> 维度目标：看他真正做了什么，而不是只说了什么。

## 关键决策 1：从 Gitee/Java 形象迁移到 GitHub/AI 工具链

### 证据
- Gitee 主页仍保留明显 Java 项目历史：
  - `xhy-db-router-springboot-starter`
  - `Xhy-Document-collection-platform`
  - `Xhy-Rpc`
- 同一主页又明确写：
  - `现在用github了！！！：https://github.com/xhyqaq`
- GitHub 近 30 天-12 个月的 repo 主题集中在：
  - `superpowers-plus`
  - `agentic-delivery`
  - `software-delivery-orchestrator`
  - `codex-auto`
  - `screenshot-plat`

### 判断
- 这不是简单双平台同步，而是明显的重心迁移。
- 他把自己的主叙事从“Java 工程项目作者”重构成“AI coding workflow builder”。

### 一致性
- 与 GitHub profile 的 `exploring AI application projects` 一致。
- 与公开视频从 Java 转向 Claude Code/Codex/agent 一致。

## 关键决策 2：把内容生产和社区转化绑成一个闭环

### 证据
- B 站签名直接挂 `code.xhyovo.cn`
- GitHub profile 同时挂 B 站和 Community
- xhyqaq.github.io 直接跳转到 `http://code.xhyovo.cn`
- Gitee 自述也写 `社区：code.xhyovo.cn`

### 判断
- 他没有把“内容”“社区”“工具”分开经营。
- 这是一个很明确的动作：把流量、关系、付费/会员和工具生态接在一起。

### 可能的底层逻辑
- 单一平台不可控，所以要把用户导到自己的社区入口。
- 社区不是附属物，而是内容和工具的承接层。

## 关键决策 3：优先做能直接消掉工作流摩擦的工具

### 案例 A：codex-auto
- 来源：https://github.com/xhyqaq/codex-auto
- 决策特征：
  - 没有做宏大平台，而是直接解决 Codex CLI 额度切换问题。
  - 明显是“我真的会用到，所以我把它做了”的项目。

### 案例 B：scan-disk
- 来源：https://github.com/xhyqaq/scan-disk
- 决策特征：
  - 从非常具体的桌面痛点切入。
  - 关注扫描、钻取、缓存、打包这种真实使用流程。

### 案例 C：screenshot-plat
- 来源：https://github.com/xhyqaq/screenshot-plat
- 决策特征：
  - 关注截屏、传输、识别和展示的闭环。
  - 重点是把多模态能力嵌到一个明确工作流里，而不是空谈“AI 视觉”。

### 综合判断
- 他做项目时明显有“摩擦优先级”意识：哪个环节最烦、最卡、最手工，就先把那里工具化。

## 关键决策 4：把“工程流程”显式产品化、文档化

### 证据
- superpowers-plus
- agentic-delivery
- software-delivery-orchestrator

### 行为模式
- 不仅复用别人流程，还会：
  - 合并入口
  - 改执行策略
  - 写安装文档
  - 做跨平台兼容
  - 重写说明和哲学

### 判断
- 他不是满足于“会用 skill”，而是要把 skill 体系再工程化一次。
- 这说明他对“流程架构”本身有很强占有欲和改造欲。

## 关键决策 5：持续公开构建，而不是只发结论

### 证据
- GitHub 公开仓库数量 33
- 多个仓库 README 写得足够可运行
- 文件收集平台 README 直接公开老项目限制和改造点

### 判断
- 他更偏向“边做边公开”，而不是闭门做完再包装。
- 这会形成一种风格：可信度来自可复现的仓库和文档，而不是来自身份背书。

## 关键决策 7：愿意公开开源旧项目，同时承认历史实现不够成熟

### 证据
- 视频：《我决定把我写的文件收集平台开源啦~》
- 公开视频转写样本显示：
  - 他明确讲了项目的真实来源、真实用户规模、真实功能细节。
  - 同时直接承认这是去年开发的项目，“和我现在的编码能力差太多”，后续阅读和拓展会有困难。

### 判断
- 这是一种比较罕见的公开姿态：既要开放成果，也不把旧项目包装成完美样板。
- 说明他对“公开构建”这件事，比对“维持完美形象”更看重。

### 一致性
- 与他在多个 README 里反复写限制、注意事项、可拓展点一致。
- 与 `技术需要沉淀` 这一价值观一致，因为它默认人会成长、代码会过时。

## 关键决策 6：在 AI coding tool 选择上，公开转向 Codex

### 证据
- 视频：《我抛弃了Claude Code全面使用 Codex ！为什么？》
- 公开视频转写样本显示：
  - 他明确说自己已经从 Claude Code 转向 Codex。
  - 不是基于品牌偏好，而是基于多个案例比较。
  - 比较核心包括：
    - 是否给出更细的落地步骤
    - 是否遵守项目现有 RESTful 风格
    - 是否遵守项目已有 rule 和入参封装

### 判断
- 这是一个明确的实际迁移决策，不是纯嘴上评测。
- 他的选择标准是工程上下文适配能力，而不是模型营销口号。

### 一致性
- 与他一贯的流程/约束/项目落地导向一致。
- 和他在 skill / workflow repo 里强调的“减少歧义和漂移”形成闭环。

## 言行一致 / 不一致

### 一致的地方
- `技术需要沉淀`
  - 对应到长期可见的 Java → Go/AI → agentic workflow 的连续构建，而不是只切标题。
- `软件工程`
  - 对应到所有工具都强调 README、流程、限制、运行方式。

### 可能的张力
- 一方面强调沉淀，另一方面内容节奏和选题明显贴近当前 AI 工具热点。
- 这不一定是虚伪，更可能是他在做一种平衡：
  - 底层方法论保持工程纪律
  - 上层选题顺着新工具和流量入口走

## 当前小结

xhyovo 的几个关键动作拼起来，像一条非常清晰的路线：

1. 先以 Java/后端项目建立工程底子。
2. 再把注意力转到 AI coding workflow。
3. 用 repo 和视频把方法论公开化。
4. 用社区把内容流量沉淀成长期关系。
