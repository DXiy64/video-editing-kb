# 🎬 个人视频剪辑总知识库（AE / PR / 剪映）

面向视频剪辑师打造的 **本地图文知识库 + AI 检索问答底座**，开箱支持 **Obsidian** 图文浏览、属性筛选，以及 **Antigravity / Cursor / Claude Code** 等 AI 工具直接挂目录精准问答。

现已内置深度清洗重构后的 **111 份逐帧核验 AE 实战图文教程（共 782 张高清标注图、5 份全量参数表）**，并预留了 **AE 表达式与脚本、Premiere Pro、剪映、个人复盘随手记** 四大扩展模块。

---

## 📁 目录结构

```text
视频剪辑总知识库/
├── .obsidian/                    # 预配置好的 Obsidian 环境，直接作为仓库打开即可
├── 00-首页（MOC总览）.md           # Obsidian 视觉导航主页
├── 00-AI检索总索引.md              # 供 AI 工具快速定位全库案例的紧凑索引表
├── index.json                    # 机器可读全库结构化元数据
├── 01-AE特效案例库/                # 111 份清洗后的 AE 实战图文案例（按插件/管线分 5 类）
│   ├── 01-纯AE原生/
│   ├── 02-Element3D与混合/
│   ├── 03-Trapcode粒子与3D/
│   ├── 04-Stardust节点粒子/
│   └── 05-物理流体与专精扩展/
├── 02-AE表达式与脚本库/            # 常用可复制表达式与脚本收藏
├── 03-PR剪辑实战库/               # Premiere Pro 剪辑/调色/音频/交付笔记
├── 04-剪映实战库/                  # 剪映高效包装与短视频流程
├── 05-个人实战随手记/              # 项目复盘与踩坑备忘
├── 90-模板/                       # Obsidian 标准笔记模板（AE/PR/剪映/随手记）
└── 99-附件与离线版/                # 公共附件目录
```

---

## 🔥 AE 特效案例库分布（共 111 份）

| 管线目录 | 数量 | 涵盖核心技术与插件 |
| :--- | :-: | :--- |
| **01-纯AE原生** | 17 份 | 不用装重型插件，打开 AE 直接做 |
| **02-Element3D与混合** | 41 份 | E3D 建模材质、序列导入、动画引擎与 E3D×粒子混合 |
| **03-Trapcode粒子与3D** | 26 份 | Particular / Form / Mir / 3D Stroke / EchoSpace / Optical Flares |
| **04-Stardust节点粒子** | 8 份 | 多节点拓扑、路径变形、Volume 流体与 3D 阵列 |
| **05-物理流体与专精扩展** | 19 份 | RealFlow / Physic3D / PhysicDesk / Newton 4 / Plexus / BAO Boa / Fluxion 等 |

---

## 🚀 使用方式

### 1. 用 Obsidian 图文速查（推荐日常使用）
1. 打开 **Obsidian** → 选择「打开本地仓库」→ 选中本目录即可；
2. 点击 `00-首页（MOC总览）.md` 总览全库，或按 `Ctrl + O` 直接输入中文关键词秒搜案例；
3. 利用顶部 YAML 属性与右侧标签栏（如 `#纯AE原生`、`#Element3D`、`#TrapcodeParticular`）快速筛选；
4. 记录新笔记时按 `Ctrl + P` → `插入模板` 选用 `90-模板/` 内的模板。

### 2. 用 AI 工具直接问答（零配置、免配 API）
直接用 **Antigravity / Cursor / Claude Code** 等工具打开本文件夹即可提问，例如：
- *“查一下知识库里纯原生不用插件能做哪些转场和火焰效果？”*
- *“我要做 E3D 模型和 Particular 粒子前后穿插，帮我调出详细步骤和踩坑点。”*
- AI 会先读取 `00-AI检索总索引.md` 锁定目标案例，再精准读取对应文档作答。

---

## ✨ 相对原仓库的知识库专项重构说明

本知识库中的 `01-AE特效案例库/` 基于 [MXINGXXX/aftereffects-tutorial-skills](https://github.com/MXINGXXX/aftereffects-tutorial-skills) 做了全面面向个人知识库的重构：
- **中文命名重构**：将 111 个同名 `SKILL.md` 转为清晰中文文件名，彻底解决 Obsidian `Ctrl + O` 重名无法搜索的问题；
- **按插件/管线 5 分类**：拆入 5 大物理文件夹，Windows 资源管理器与 Obsidian 均直观可查；
- **深度去噪**：清除全部面向自动化 Agent 的 `AE MCP` / `ok-use` / `computer use` 三级退化链噪音段落，同时智能保留有实用价值的 JSX / 表达式代码；
- **属性标准化**：为全部 111 篇重构规范 Obsidian YAML Frontmatter（`software` / `pipeline` / `plugin_required` / `plugins` / `category` / `source_url` / `duration` / `tags`）；
- **全图补齐**：修复并嵌入原仓库中未在正文引用的 15 张漏链图片，实现 782/782 张标注图全覆盖、0 断链；
- **双索引体系**：新增 `00-首页（MOC总览）.md`、`00-AI检索总索引.md` 与 `index.json`。

---

## 🙏 来源致谢与许可协议

- 本库采用 **[CC BY-NC-SA 4.0](LICENSE)**（署名-非商业性使用-相同方式共享 4.0 国际）协议。
- `01-AE特效案例库/` 教程内容原视频与教学思路归 B 站 UP 主 **[AE胡老师](https://space.bilibili.com/360442264)** 所有，结构化初版整理归功于开源项目 **[MXINGXXX/aftereffects-tutorial-skills](https://github.com/MXINGXXX/aftereffects-tutorial-skills)**。请前往原 B 站视频支持原作者！