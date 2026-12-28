---
category: 插件与预设库
software: "After Effects"
plugins:
  - AE原生
status: 必看备用
tags:
  - AE
  - GMV
  - 原生平替
  - 插件
  - 工程规范
  - 母版复用
---

# 收费插件 AE 原生免费平替速查表（含工程管理与母版流）

装插件报错、换电脑没装全、或者刚入坑不想花时间折腾第三方插件？**其实 90% 的 GMV 爆款质感，用纯 AE 原生效果就能做到八九成还原**，而且零崩溃、渲染稳、换机直接打开不丢特效。

---

## 一、六大收费插件 AE 原生零插件平替总表

| 收费插件（常用子效果） | AE 原生免费平替方案 | 核心起手参数（照抄即用） |
| :--- | :--- | :--- |
| **Sapphire — `S_Shake`**<br>（击杀震动 / 手持呼吸） | **`动态拼贴（Motion Tile）` + `变换（Transform）` + `wiggle` 表达式** | 1. 上层加 `Motion Tile`：`Output Width/Height = 150 ~ 200`，勾 `Mirror Edges`；<br>2. 下层加 `Transform`（别直接动原层 `Position` 以免裁边），给位置打表达式或配合滑块衰减：`wiggle(18, 35)`（击杀瞬震）或 `wiggle(1.2, 8)`（低频呼吸）；<br>3. 开启图层运动模糊（或勾 `Use Comp Shutter Angle` 设为 `180°`）。 |
| **Sapphire — `S_BlurMoCurves`**<br>（缩放/平移曲线转场） | **`Motion Tile` + `Transform`（或空对象父子级）+ 运动模糊** | 切点前后拆成两段调整图层，用 `Motion Tile（200 + Mirror Edges）` 防黑边，`Transform` 给 `Scale / Position / Rotation` 拉倒 V 速度曲线并开启 `运动模糊`（详见 [[空对象3D翻折与LumaFade漏光转场]]）。 |
| **Sapphire — `S_WarpChroma`**<br>（击杀放射色散） | **`VR 色差（VR Chromatic Aberrations）`** 或 **`转换通道（Shift Channels）` 三层叠加** | **最快法**：搜 AE 原生 **`VR 色差`**，把 `Red / Green / Blue` 分别设为 `+12 / 0 / -12`（击杀当帧起冲，6 帧回 `0`）；<br>**精细法**：复制 3 层原视频，分别用 `Shift Channels` 只留 R/G/B 通道，顶上两层改 `相加（Add）`，微调红蓝层 `Scale` 到 `101.5% / 98.5%`。 |
| **Sapphire — `S_Flicker`**<br>（蓄力微闪） | **`曝光度（Exposure）`** + `wiggle` 表达式 | 调整图层加 `Exposure`，给 `曝光度` 打表达式 `wiggle(18, 0.35)`，用关键帧控制图层不透明度进出（或建纯黑层把不透明度挂 `wiggle(20, 25)`）。 |
| **Sapphire — `S_Mosaic`**<br>（单帧马赛克冲击） | **`效果 > 风格化 > 马赛克（Mosaic）`** | `水平块 = 40`、`垂直块 = 24`，务必勾选 **`锐化颜色（Sharp Colors）`**（否则边缘发糊）。 |
| **Deep Glow**<br>（高级物理衰减辉光） | **三层叠加原生 `发光（Glow）` 法**（高/中/大半径） | 单层原生 `Glow` 发硬假亮，叠 3 个原生 `Glow` 立刻逼近 Deep Glow：<br>• 第 1 层：`Threshold 80%`、`Radius 15`、`Intensity 0.6`<br>• 第 2 层：`Threshold 80%`、`Radius 65`、`Intensity 0.35`<br>• 第 3 层：`Threshold 80%`、`Radius 180`、`Intensity 0.2`<br>*配合项目色深 **`16bpc`**，光晕过渡极度丝滑！* |
| **Twixtor**<br>（丝滑慢放与卡点变速） | **AE 原生 `时间重映射（Ctrl+Alt+T）` + `帧混合（像素运动）`** | 开启图层时间轴的 **`帧混合` 第二档（实心斜杠 = 像素运动 Pixel Motion）**，在值图表直接拉 Velocity 曲线精准钉鼓点（完整教程见 [[原生时间重映射与值图表精准卡点]]）。 |
| **RSMB**<br>（自然动态模糊） | **`CC Force Motion Blur`** 或 **`像素运动模糊（Pixel Motion Blur）`** | 调整图层加 **`CC Force Motion Blur`**（更快更稳）：`Motion Blur Samples = 8 ~ 16`，`Shutter Angle` 在 `24fps` 给 **`140° ~ 200°`**、`60fps` 给 **`90° ~ 130°`**；剪辑时先关小眼睛。 |
| **Magic Bullet Looks（MBL）**<br>（电影感调色） | **AE 原生 `Lumetri 颜色（Lumetri Color）`** | • **基本校正**：对比度 `+12`、高光 `-15`、阴影 `-10`；<br>• **曲线**：微拉柔和 S 型，暗部黑场略抬一点胶片灰；<br>• **色轮和匹配**：阴影推冷青蓝、高光推暖金黄；<br>• **晕影**：数量 `-0.8 ~ -1.5` 压暗四周聚焦中心准星。 |
| **BCC（Lens Blur / Directional / Glitch）** | • `BCC Lens Blur` → **`摄像机镜头模糊（Camera Lens Blur）`**<br>• `BCC Directional Blur` → **`Motion Tile` + `定向模糊`**<br>• `BCC Video Glitch` → **`VR 数字故障（VR Digital Glitch）`** | • `Camera Lens Blur` 务必勾选 **`重复边缘像素（Repeat Edge Pixels）`** 防黑边；嫌慢直接换 `快速方框模糊（Fast Box Blur）`；<br>• `VR 数字故障`（AE 原生自带）调低 `Distortion / Color Distortion` 即可快速出赛博故障帧，也可搭配 `分形杂色 + 置换图` 自制撕裂。 |

> [!tip] 零插件组合拳实战原则
> 1. 所有原生平替里，**`Motion Tile（输出宽/高 150~200 + 勾选 Mirror Edges）`** 永远排在模糊/位移/畸变效果的**最上方**；
> 2. 只要用了三层原生 `Glow` 或 `Lumetri` 强暗角，务必把项目色深切到 **`16bpc`**（按住 `Alt` 点项目面板底部的 `8 bpc`），否则高光边缘和暗角会出现明显色带！

---

## 二、GMV 工程目录规范与防崩 / 防脱机闭环

装好插件或用原生平替后，真正拉开“折腾半天重做”与“稳定日更”差距的，是**工程管理习惯**。

### 1. 标准硬盘文件夹结构（每个项目独立建一个总目录）
不要把录屏散落在桌面、BGM 留在下载文件夹！每开一支新 GMV，直接建好以下 5 个子目录：

```text
2026-04_瓦罗兰特_25s精华片/
├── 01_Footage/       # LosslessCut 切好的 60/120fps 短击杀切片
├── 02_Audio/         # BGM 原曲 + SFX 枪声/风声/蓄力音效包 + Vegas 回导的 .wav
├── 03_Project/       # .aep 工程文件 + Auto-Save 自动保存目录
├── 04_Render/        # 预览片 + ProRes 中间片 + 最终 B站4K/抖音1080P 成片
└── 05_Assets/        # 漏光素材、粒子叠加层、字体、LOGO/头像 PNG
```

### 2. `Collect Files（收集文件）`：换电脑 / 发工程绝不脱机彩条
如果要把 `.aep` 工程拷到另一台电脑、发给合作剪辑，或者做完归档备份：
1. 点菜单 **`文件 > 依赖项 > 收集文件（File > Dependencies > Collect Files）`**；
2. 源文件选项选 **`全部（All）`**（或仅打包最终成片合成选 **`对于所选合成（For Selected Comps）`**）；
3. 点击 `收集（Collect）`，AE 会自动把工程里用到的全部视频切片、音频、贴图拷贝进同一个 `(Footage)` 文件夹并自动重置相对路径，彻底告别“媒体脱机”彩条！

### 3. `Auto-Save（自动保存）` 防崩黄金设置
GMV 叠加重特效难免闪退，打开 **`编辑 > 首选项 > 自动保存（Auto-Save）`**：
- 勾选 **`自动保存项目`**，间隔设为 **`5 分钟`**（别留默认 20 分钟，崩一次白干半小时！）；
- 最大项目版本数设为 **`15 ~ 20`**；
- 保存位置选 **`自定义位置`** 指向高速 SSD 专用备份文件夹（避免污染主工程目录）。
- *养成肌肉记忆*：每次调完一条满意的变速曲线或 Roto 冻结完，顺手按一次 **`Ctrl + S`**！

### 4. 空白 `.aep` 母版复用流（10 分钟起新片）
不必每次建新项目都重配一遍 6 层结构、帧率、色深和防压缩层：
1. 新建一个标准工程，配齐：
   - 主合成：`1920 × 1080`（或竖屏 `1080 × 1920`）、**`24fps`**、项目色深 **`16bpc`**；
   - 按 [[标准时间轴分层架构]] 建好 `L1` ~ `L6` 占位调整图层（预先挂好 `L1` 钝化蒙版+细噪点防压缩、`L2` 调色、`L3` 常驻高阈值发光、`L4` 震动与呼吸感，并全部**关闭小眼睛**）；
   - 项目窗口里预先建好 `01_Comps`、`02_Footage`、`03_Audio`、`04_Precomps` 四个收纳箱。
2. 另存为 **`GMV_24fps_MasterTemplate.aep`**，右键该文件属性勾选 **“只读（Read-only）”** 防止误覆盖。
3. 以后每次剪新片，直接双击打开母版 → **`Ctrl + Shift + S` 另存到新项目的 `03_Project/`**，导入素材和 BGM 即可直接开剪！

## 🔗 相关笔记
- [[GMV常用插件与脚本清单]]
- [[标准时间轴分层架构]]
- [[原生时间重映射与值图表精准卡点]]
- [[空对象3D翻折与LumaFade漏光转场]]
- [[AE预览防卡顿与内存缓存优化]]
- [[FPS竖屏构图HUD高亮与16bpc色深管理]]
