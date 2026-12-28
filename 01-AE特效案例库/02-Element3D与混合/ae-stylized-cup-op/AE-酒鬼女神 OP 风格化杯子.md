---
title: "酒鬼女神 OP 风格化杯子（Element 3D + CC Threshold RGB）"
slug: "ae-stylized-cup-op"
software: "After Effects"
pipeline: "02-Element3D与混合"
plugin_required: true
plugins:
  - "Element 3D"
category: "3D / Element 3D"
summary: "《酒鬼女神》OP 风格化 3D 杯子动效"
source_creator: "AE胡老师"
source_url: "https://www.bilibili.com/video/BV1eZCizHEW1/"
duration: "04:50"
images_count: 7
has_parameter_sheet: false
tags:
  - AE
  - AE特效案例
  - 需第三方插件
  - Element3D
  - 酒鬼女神-OP-风格化杯子
  - ae-native
  - element-3d
  - 粒子
  - glass
  - 玻璃
---
# 酒鬼女神 OP 风格化杯子（Element 3D + CC Threshold RGB）

`[需插件: Video Copilot Element 3D v2.2.3]`（叠加 AE 原生 `CC Threshold RGB` 风格化）

> **来源教程**：B 站 UP 主 **AE胡老师**《【AE教程】酒鬼女神OP风格化杯子》（`BV1eZCizHEW1`）  
> **规格核验**：录屏视频为 `1920×1080`、`30.00 fps`（`290.4 s`）；教程工程合成 `合成 1` 为 **`1920×1080`、`25.00 fps`**（经典 3D 渲染器）。

![参考对比与实测色板](images/01_overview_style.jpg)

## 一、核心效果与实测色板

教程通过 **3D 简化建模 + 高对比环境反射 + 通道阈值二值化**，把写实玻璃杯压平为具有动画 OP 张力的红白黑硬边色块。

| 阶段 | 采样帧 | 实测 HEX 色板（K-Means 主色） | 说明 |
|---|---|---|---|
| 原作参考画面 | `00:12` | `#A7203B` · `#D56879` · `#DFCDCE` · `#FBFAF7` · `#433C45` · `#100D10` | 酒红主调、玫瑰高光与深色墨线 |
| E3D 裸玻璃+液体 | `03:48` | `#A30A16` · `#BDD3D7` · `#2C4D7B` · `#7D868C` | `Glass` 屏幕叠加透出内部 `Paint Red` |
| 阈值化前 | `04:09` | `#810309` · `#D4AEB4` · `#96787C` · `#6F4347` · `#010101` | 物理环境调光后高光分布清晰 |
| **阈值化终态** | **`04:48`** | **`#E00106` · `#FBF7F7` · `#958B8C` · `#504A4A` · `#010101`** | **`CC Threshold RGB` 压平为高饱和 OP 红白黑** |

## 二、无第三方插件原生替代方案

若目标环境未安装 `Video Copilot Element 3D v2.2.3`，可采用以下纯 AE 原生方案复刻同类 OP 风格化杯子：

1. **伪 3D 杯体（`CC Cylinder`）**：新建 `800×800` 预合成，绘制矩形红酒液层 + 白色半透明反光条，在主合成添加原生 `CC Cylinder`（`matchName`: `CC Cylinder`），通过 `Rotation X/Y/Z` 实现多角度旋转，复制 3 层手动摆成环形构图。
2. **真 3D 拉伸替代（Cinema 4D / 高级 3D 渲染器）**：将合成渲染器切换为 Cinema 4D 或 Advanced 3D，用钢笔工具绘制杯体半截面或圆环形状并开启「几何选项 → 拉伸深度」，分别设置红色酒液与亮白描边高光。
3. **风格化统一收口**：在调整图层叠加原生 `CC Threshold RGB`（`R/G/B Threshold = 127.5`）或 `色调分离 (Posterize)`（级别 `2–3`）+ `着色 (Tint)`（暗部 `#010101` / 亮部 `#E00106` 或 `#FBF7F7`）。

## 三、分步制作流程（像素核验终值）

### Step 1：新建合成、摄像机与挂载 Element 3D

![新建合成与挂载 Element 3D](images/02_comp_e3d_setup.jpg)

1. 按 `Ctrl+N` 新建合成 **`合成 1`**，分辨率 **`1920×1080`**，帧率 **`25.00 fps`**（注意与录屏 `30.00 fps` 区分）。
2. 新建 **35mm 摄像机**（`摄像机 1`）与 **白色纯色层**（`白色纯色 1`）。
3. 选中 `白色纯色 1`，添加效果 **`Video Copilot → Element`**（实测版本 `Element 2.2.3`），渲染模式保持「完全渲染」，点击 `Scene Setup` 进入 3D 建模界面。

### Step 2：E3D 原语拼杯（管 + 圆柱封底）

![E3D 原语拼杯与分段核验](images/03_cup_modeling.jpg)

1. **杯壁（`管` / Tube）**：
   - 半径（Radius）：**`0.60`**
   - 内半径（Inner Radius）：**`89.0%`**（形成较薄的玻璃杯壁）
   - 分段（Segments）：提升至 **`109`**（顶点数由 `6976` 升至 **`27,032`**，面数 **`13,516`**）
   - 倒角（Bevel）：**`0.02`**，倒角分段数：**`3`**
2. **杯底（`圆柱` / Cylinder）**：
   - 半径：**`1.00`**（通过缩放与 Y 轴压扁贴合杯底）
   - 高度分段：**`1`**，倒角：**`0.02`**，倒角分段数：**`3`**
   - 终态模型规格：顶点数 **`2,108`** / 面数 **`992`**
3. **组合总面数**：**`29,140` 顶点 / `14,508` 面**。

> **关键纠偏提示**：原始 OCR 易将 `管` 的 `半径 0.60` 误读为 `内半径 0.60`。经点阵放大核验，杯壁实际为 **`半径 0.60`、`内半径 89.0%`、`分段 109`**。分段不足会导致后续锥化变形出现硬折面。

### Step 3：锥化变形塑形与环形粒子复制

![锥化变形与环形粒子复制](images/04_taper_replicator.jpg)

返回 AE「效果控件」，在 `Element` 效果下设置：

1. **锥化变形（收窄杯底）**：
   - 路径：`群组 1 → 多物体 → 变形`（勾选「启用」）→ **`锥化`**（勾选「启用」）
   - 数量（Amount）：**`-0.3`**（点阵核验值；负值使杯底向内收拢呈酒杯轮廓）
   - 曲线（Curve）：**`0.0`**，对称：不勾选
2. **环形粒子复制（多杯构图）**：
   - `粒子数量`：**`3`**
   - `复制形状`：**`环形`**
   - `位置 XY`：**`960.0, 540.0`**
   - `形状缩放`：`10.00` → **`13.80`**
   - `X / Y / Z 缩放`：**`1.00 / 1.00 / 1.00`**
   - `X 旋转`：**`-90.0°`**（将环面转平），`Y 旋转`：初值 `0.0°` → 终态 **`+84.0°`**，`Z 旋转`：**`0.0°`**
3. **粒子样式与朝向**：
   - `粒子大小`：**`10.00`**
   - `粒子旋转 → 方向`：**`沿着表面`**
   - `X / Y / Z 旋转粒子`：中段 **`+36.0° / +30.0° / 0.0°`**（`02:36`），终态 **`+44.0° / +54.0° / 0.0°`**（`04:48`）

### Step 4：Glass 玻璃材质与高对比环境贴图

![Glass 材质与环境贴图对比度](images/05_glass_env_contrast.jpg)

重新进入 E3D `Scene Setup`：

1. **杯体材质**：从 `Materials → Physical` 选择 **`Glass`** 分别赋予杯壁（管）与杯底（圆柱）。
2. **混合模式**：选中 `Glass` 材质属性，将混合模式改为 **`屏幕`（Screen）**，取消勾选「强制不透明」，`Alpha 阈值` 保持 **`1.0%`**。
3. **环境贴图锐化**：打开 `环境贴图` 纹理编辑弹窗（`Basic_2K_03.jpg`，`2048×1024`）：
   - `伽玛`：**`2.20`**
   - `对比度`：从 `0.0%` 拉高至 **`81.0%`**（让玻璃反光切成明快色块，大幅提升后续阈值化锐利度）
   - `饱和度`：**`100.0%`**

### Step 5：杯内红色酒液与物理环境旋转

![杯内液体与物理环境设置](images/06_liquid_render_env.jpg)

1. **红色酒液占位**：在 `Scene Setup` 中新建 **`圆柱`**，压扁并缩放至杯内合适液面高度，从 `Materials → Physical` 赋予 **`Paint Red`** 材质。
2. **物理环境打光**（返回 AE「效果控件」→ `渲染设置 → 物理环境`）：
   - `曝光`：`1.00` → **`1.26`**
   - `伽玛`：`1.00` → **`1.20`**
   - `照明变化`：**`25.0%`**
   - `旋转环境贴图`：`X` **`+13.0°`**、`Y` **`+95.0°`**、`Z` **`0.0°`**（微调高光条带在杯壁上的落点）

### Step 6：CC Threshold RGB 风格化与终态动画

![CC Threshold RGB 前后对比与终态](images/07_threshold_rgb_final.jpg)

1. 选中 `白色纯色 1`，添加 AE 原生效果：**`效果 → 风格化 → CC Threshold RGB`**（`matchName`: `CC Threshold RGB`）。
2. 保持默认硬边阈值参数：
   - `Red Threshold`：**`127.5`**
   - `Green Threshold`：**`127.5`**
   - `Blue Threshold`：**`127.5`**
   - `Invert Red / Green / Blue Channel`：全部**不勾选**
   - `Blend Original`：**`0.0`**（如需保留轻微玻璃灰阶可微调至 `5%–15%`）
3. 对 `粒子复制 → Y 旋转` 或 `粒子旋转 X/Y/Z` 打关键帧，即可得到富有节奏感的动画 OP 多杯转动镜头。

## 四、参数核验与纠偏清单

| 参数项 | 原始低清 OCR 误读 | 像素/点阵核验终值 |
|---|---|---|
| 工程帧率 | 易与录屏 `30 fps` 混淆 | **`25.00 fps`**（录屏为 `30.00 fps`） |
| 管（Tube）半径 / 内半径 | `内半径 0.60` | **`半径 0.60`、`内半径 89.0%`** |
| 管（Tube）分段 | 未读全 | **`109`**（`27,032` 顶点 / `13,516` 面） |
| 锥化（Taper）数量 | `刁 · 3` | **`-0.3`**（ASCII 点阵核验） |
| 环境贴图对比度 | `0.0%` | **`81.0%`**（`Basic_2K_03.jpg`） |
| 物理环境曝光 / 伽玛 | `1.00 / 1.00` | **`1.26 / 1.20`**（旋转 `X+13° / Y+95°`） |

---

## 附：可用脚本与表达式参考

```javascript
(function () {
    app.beginUndoGroup("ae-stylized-cup-op");
    var comp = app.project.items.addComp("合成 1", 1920, 1080, 1.0, 15.0, 25.0);
    comp.openInViewer();

    var solid = comp.layers.addSolid([1, 1, 1], "白色纯色 1", 1920, 1080, 1.0, 15.0);
    var cam = comp.layers.addCamera("摄像机 1", [960, 540]);

    var fx = solid.property("ADBE Effect Parade");
    var hasE3D = false;
    for (var i = 0; i < app.effects.length; i++) {
        if (app.effects[i].matchName === "VIDEOCOPILOT 3DArray") {
            hasE3D = true;
            break;
        }
    }
    if (hasE3D) {
        fx.addProperty("VIDEOCOPILOT 3DArray");
    } else {
        // 无 E3D 时回退为原生 CC Cylinder，避免脚本报错
        var cyl = fx.addProperty("CC Cylinder");
        if (cyl) {
            cyl.property(1).setValue(180);
        }
    }

    var thr = fx.addProperty("CC Threshold RGB");
    if (thr) {
        thr.property(1).setValue(127.5); // Red Threshold
        thr.property(2).setValue(127.5); // Green Threshold
        thr.property(3).setValue(127.5); // Blue Threshold
        thr.property(7).setValue(0.0);   // Blend Original
    }
    app.endUndoGroup();
})();
```
