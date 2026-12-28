---
tags:
  - MOC
  - 知识库首页
  - 视频剪辑
---

# 🎬 个人视频剪辑总知识库（AE / PR / 剪映）

> [!tip] 快速上手指南
> - **Obsidian 秒搜**：按 `Ctrl + O` 直接输入中文关键词（如「火焰」「酒杯」「破碎」「转场」）秒开图文教程。
> - **按条件筛查**：打开右侧标签面板点 `#纯AE原生`、`#Element3D`、`#TrapcodeParticular`，或直接按下方 5 大管线浏览。
> - **AI 检索问答**：用 Antigravity / Cursor 等 AI 工具打开本文件夹，让它先读 [[00-AI检索总索引]] 再定位具体教程，既快又省上下文。
> - **记录新笔记**：按 `Ctrl + P` → `插入模板`，选用 `90-模板` 下的标准模板。

---

## 🗺️ 全库模块架构

```mermaid
flowchart LR
    Root["🎬 视频剪辑总知识库"] --> M1["01-AE特效案例库<br/>111份逐帧核验图文"]
    Root --> M2["02-AE表达式与脚本库<br/>高频表达式/JSX收藏"]
    Root --> M3["03-PR剪辑实战库<br/>剪辑/调色/字幕/混音"]
    Root --> M4["04-剪映实战库<br/>高效出片/包装技巧"]
    Root --> M5["05-个人实战随手记<br/>接单复盘/踩坑记录"]
    M1 --> P1["01-纯AE原生"]
    M1 --> P2["02-Element3D与混合"]
    M1 --> P3["03-Trapcode粒子与3D"]
    M1 --> P4["04-Stardust节点粒子"]
    M1 --> P5["05-物理流体与专精扩展"]
```

---

## 📦 其他剪辑模块入口（持续扩充）

- 🧮 [[02-AE表达式与脚本库/00-AE表达式与脚本总览|02 · AE 表达式与脚本库]] — 常用弹性、循环、防缩放描边、音频驱动等一键复制代码
- 🎞️ [[03-PR剪辑实战库/00-PR剪辑实战总览|03 · Premiere Pro 剪辑实战库]] — 代理剪辑、Lumetri 调色、动态链接与导出规范
- ✂️ [[04-剪映实战库/00-剪映实战总览|04 · 剪映实战库]] — 短视频包装、字幕特效、花字与效率流程
- 📝 [[05-个人实战随手记/00-实战复盘与踩坑日志|05 · 个人实战随手记]] — 日常项目复盘、客户需求套路与避坑备忘
- 🤖 [[00-AI检索总索引|AI 检索总索引]] — 供 AI 工具快速定位全库案例的轻量目录表

---

## 🔥 01 · AE 特效案例库（共 111 份 · 782 张高清标注图）

### 01 · 纯 AE 原生（零插件 / Deep Glow 可选）（17 份）
> 不用装重型插件，打开 AE 直接做

- [[AE-动漫火焰制作]] — 纯程序化赛璐璐动漫发光火焰（含双层原生 Glow 替代）（`AE原生 / Deep Glow` · `06:39`）
- [[AE-导入 3D 模型动画完全指南]] — FBX 烘焙动画导入 AE 2027 高级 3D 与动画选项载入（`AE原生` · `03:56`）
- [[AE-卡通渐进式多条转场 Cartoon Multi-Bar Wipe Tra]] — 渐进式多条卡通转场（径向渐变驱动 Card Wipe）（`AE原生` · `03:58`）
- [[AE-玻璃切片效果]] — 长虹玻璃切片折射与动态错位抖动墙（`AE原生` · `03:21`）
- [[AE-原生黑白闪冲击帧与横向拉丝笔触]] — 黑白闪冲击帧与横向拉丝笔触（`AE原生` · `04:15`）
- [[AE-制作卡通卡片人物白边抽帧背板]] — 卡通立绘白边抽帧跳动背板（`time` 表达式）（`AE原生` · `02:45`）
- [[AE-3D 文字拖尾（纯原生零插件） 3D Perspective Text]] — 3D 描边文字透视推进与 Echo 残影拖尾（`AE原生` · `02:20`）
- [[AE-螺旋胶卷破碎制作]] — 螺旋胶卷圆柱盘旋与局部玻璃碎裂（Shatter 粘性）（`AE原生` · `06:08`）
- [[AE-风格化环形音频频谱]] — 风格化环形透视音频频谱（3D Stroke 可选描边）（`AE原生 / Trapcode 3D Stroke` · `04:10`）
- [[AE-礼盒折叠转真实 3D 礼盒动画]] — 6 面 3D 礼盒铰链折叠疾转切换真实礼盒（`AE原生 / Element 3D` · `07:52`）
- [[AE-卡通燃烧转场]] — 圆形毛边缩放 + 反向 Alpha 错帧火圈燃烧转场（`AE原生 / Deep Glow` · `02:33`）
- [[AE-文字卡片翻转与 RGB 描边拖尾动画]] — 原生卡片擦除双面翻转文字与 RGB 错帧描边（`AE原生` · `06:55`）
- [[AE-电波扩散特效]] — 无线电波扩散 + 色光渐变与亮度遮罩双层环（`AE原生 / Deep Glow` · `04:58`）
- [[AE-制作流动水彩线条背景]] — 7 步纯原生分形拉丝水彩流动条纹背景（`AE原生` · `03:35`）
- [[AE-制作图书打开效果]] — 纯原生 3D 图层翻转打开图书动画（`AE原生` · `14:08`）
- [[AE-制作胶卷环绕]] — 纯原生 3D 胶卷圆环环绕旋转展示（`AE原生` · `02:47`）
- [[AE-制作酒鬼女神倒酒效果]] — 风格化《酒鬼女神》倒酒液体动效（`AE原生` · `03:20`）

### 02 · Element 3D 与 3D 混合管线（41 份）
> E3D 建模材质、序列导入、动画引擎与 E3D×粒子混合

- [[AE-玻璃破碎 · 裂缝光效]] — 玻璃破碎与裂缝紫粉自发光、放射光芒（`Element 3D / Trapcode Shine / Deep Glow` · `05:03`）
- [[AE-时间静止 定格残影拖尾]] — 《明日方舟》PV 风时间静止/定格残影拖尾（`Element 3D / Trapcode Particular` · `04:45`）
- [[AE-制作概念线条运动]] — 抽象概念 3D 线条流体雕塑（零外部素材）（`Element 3D` · `03:22`）
- [[AE-3D 逐张发牌动画]] — 3D 逐张发牌散牌动画（Animation Engine 形状顺序）（`Element 3D` · `04:15`）
- [[AE-视觉错觉文字 图片空间投射]] — 视觉错觉空间投射文字/图片（Anamorphic 阶梯 OBJ）（`Element 3D` · `05:18`）
- [[AE-风格化黑白 3D 书本按人物轮廓炸开]] — 风格化黑白 3D 书本按人物轮廓炸开（Layer 发射）（`Element 3D / Trapcode 3D Stroke` · `06:06`）
- [[AE-风格化场景制作]] — 黑白高光阈值 + 白描边 3D 心形升空阵列（`Element 3D` · `03:17`）
- [[AE-动漫镜中人物制作]] — E3D 雕花圆镜多图阵列与玻璃反光叠加（`Element 3D` · `12:00`）
- [[AE-意境雨伞翻书]] — 意境雨伞翻书（Force Opacity 99 + 弯曲 + 掉落星星）（`Element 3D / Trapcode Particular` · `15:08` · `附参数表`）
- [[AE-金色流光线条与翻飞书页]] — 金色流光线条、星点与 E3D 预渲染翻飞书页（`Element 3D / Trapcode Particular / Deep Glow` · `15:24` · `附参数表`）
- [[AE-动漫花瓣雨]] — 动漫花瓣雨（E3D 预渲染 + 流体 + Deep Glow 2 色差）（`Element 3D / Trapcode Particular / Deep Glow` · `04:43`）
- [[AE-E3D × Particular 真实前后穿插]] — E3D × Particular 真实前后穿插（Z-Buffer 深度交互）（`Element 3D / Trapcode Particular` · `09:39`）
- [[AE-音游金属方块起伏]] — 音游风 3D 铬金属方块阵列噪波起伏（`Element 3D` · `02:54`）
- [[AE-Candy 风卡通白边魔方动画]] — Candy 风白边镂空 3×1×3 魔方拼图动画（`Element 3D` · `03:39`）
- [[AE-制作卡通玻璃破碎]] — 径向紫粉折射卡通玻璃碎片炸开（`Element 3D` · `02:54`）
- [[AE-制作卡通水面花瓣]] — 卡通水面 3D 花瓣倒影与原生焦散涟漪（`Element 3D` · `06:02`）
- [[AE-卡通玻璃星空钟摆球]] — 四色星空玻璃牛顿摆球单摆循环动画（`Element 3D` · `10:34`）
- [[AE-方块图像转场]] — 网格自动追踪切片 Z 轴 8 层方块穿梭转场（`Element 3D` · `03:53`）
- [[AE-制作卡通风车转动]] — 弯曲四叶卡通风车阵列与风吹叶片粒子（`Element 3D / Trapcode Particular` · `06:55`）
- [[AE-制作魔法卡牌]] — 3D 翻转魔法卡牌与环形流光描边（`Trapcode 3D Stroke / Element 3D` · `14:22`）
- [[AE-制作炫酷掌中城市特效]] — 掌中悬浮 3D 微缩城市立体合成（`Element 3D` · `10:31`）
- [[AE-制作桌面圣诞树汇聚]] — 桌面圣诞树星光粒子汇聚成树（`Trapcode Form / Trapcode Starglow / Element 3D` · `08:24`）
- [[AE-制作音游方块螺旋空间]] — 音游风 3D 方块螺旋空间推进阵列（`Element 3D` · `06:01`）
- [[AE-制作 MC 冰屋生长方块动画]] — MC 冰屋像素方块逐层生长动画（`Element 3D` · `04:50`）
- [[AE-制作桌面电脑透视效果]] — 桌面电脑屏幕 3D 空间透视穿出（`Element 3D` · `05:47`）
- [[AE-制作铠甲组合动画]] — 分件铠甲 3D 空间飞入组合动画（`Element 3D` · `06:31`）
- [[AE-制作 MC 城堡生长动画]] — MC 城堡大型方块结构生长动画（`Element 3D` · `03:15`）
- [[AE-制作方舟 P3 教室场景与花瓣飘落]] — 《明日方舟》P3 风格化 3D 教室氛围（`Trapcode Particular / Deep Glow / Element 3D` · `07:17`）
- [[AE-镜头运动中铠甲合成]] — 镜头运动跟踪中的 3D 铠甲实景合成（`Element 3D` · `06:17`）
- [[AE-魔法少女灵魂宝石 3D 渲染与辉光]] — 魔法少女多面体灵魂宝石折射发光（`Element 3D / Deep Glow / Pro Shaders 2` · `04:18`）
- [[AE-制作王者荣耀阶梯生长动画]] — 《王者荣耀》风 3D 阶梯逐级生长（`Element 3D` · `07:16`）
- [[AE-制作崩坏炫彩心脏]] — 《崩坏》风全息炫彩箔材质 3D 心脏（`Element 3D` · `05:57`）
- [[AE-制作崩坏时间隧道]] — 《崩坏》风 3D 几何时间隧道穿梭（`Element 3D` · `06:37`）
- [[AE-制作崩坏水晶苹果]] — 《崩坏》风透明折射水晶苹果质感（`Element 3D` · `06:40`）
- [[AE-崩坏罗盘水下气泡效果]] — 《崩坏》风 3D 罗盘与水下上升气泡（`Element 3D / Trapcode Particular` · `07:30`）
- [[AE-制作崩坏悬挂胶片效果]] — 《崩坏》风 3D 悬挂飘动胶片阵列（`Element 3D` · `08:52`）
- [[AE-一键胶卷空间制作]] — 一键生成 3D 胶卷空间环绕展示（`Element 3D` · `06:26`）
- [[AE-火影变脸特效]] — 《火影》风 3D 几何面具翻转切换变脸（`Element 3D` · `05:21`）
- [[AE-酒鬼女神 OP 风格化杯子]] — 《酒鬼女神》OP 风格化 3D 杯子动效（`Element 3D` · `04:50`）
- [[AE-制作地面生长动画]] — 3D 地面几何结构生长与辉光氛围（`Element 3D / Deep Glow` · `04:56`）
- [[AE-制作 3D 剑阵环绕]] — 3D 飞剑阵列环绕旋转剑阵特效（`Element 3D` · `04:35`）

### 03 · Trapcode 粒子与 3D 系列（26 份）
> Particular / Form / Mir / 3D Stroke / EchoSpace / Optical Flares

- [[AE-漫剪 PV 科技感腐蚀消散转场]] — 漫剪 PV 像素腐蚀消散转场（含全量参数表）（`Trapcode Particular / Trapcode Form / Deep Glow` · `19:38` · `附参数表`）
- [[AE-制作 MC 风格像素文字汇聚]] — Minecraft 风格像素方块文字斜向羽化汇聚（`Trapcode Form / Deep Glow` · `04:18`）
- [[AE-单实例 4 系统无限烟花]] — 单实例 4 系统无限烟花级联爆开与拖尾（`Trapcode Particular` · `05:55`）
- [[AE-动漫彩条运动与立体扭转飘带]] — 立体五色动漫彩带扭转飘带（`Trapcode Particular` · `04:27`）
- [[AE-制作卡通 Q 弹网格背景]] — 卡通 Q 弹网格背景（含弹性表达式 & Start at Birth 避坑）（`Trapcode Particular` · `04:16`）
- [[AE-制作字符空间]] — 多字体 3D 字符上升空间（26 帧裁剪避坑）（`Trapcode Particular` · `05:14`）
- [[AE-爱心粒子爆炸]] — 爱心粒子圆盘爆开先快后慢与延迟湍流飘散（`Trapcode Particular / Deep Glow` · `06:03`）
- [[AE-粒子意境瀑布]] — 双组粒子蒙太奇拆分意境瀑布（圆环图层发射）（`Trapcode Particular` · `08:23`）
- [[AE-绚丽丝光穿梭背景]] — 绚丽丝光上下穿梭背景（1:10 细条精灵）（`Trapcode Particular / Trapcode 3D Stroke / Trapcode Starglow / Deep Glow` · `05:01`）
- [[AE-流光速度线与冲击波隧道制作]] — 圆环发射锥形流光速度线与等距冲击波隧道（`Trapcode Particular / Deep Glow` · `06:19`）
- [[AE-黑球效果]] — 黑球星盘黑洞与红白条纹吸积环（CC Flo Motion）（`Trapcode Particular` · `09:00`）
- [[AE-动漫 OP 光线三镜头]] — 动漫 OP 光线三镜头（光流线 / Form 星云球 / 方形光柱）（`Trapcode Particular / Trapcode Form / Trapcode Starglow` · `19:21` · `附参数表`）
- [[AE-动漫文字阵列水波扩散动效 Anime Grid Text Motion]] — 动漫文字阵列 7×6 水波扩散与双蒙版晕染（`Trapcode Form` · `10:11`）
- [[AE-花海动画]] — 摇曳花海 3D 阵列（循环闭环 + Shading 受光）（`Trapcode Form` · `06:33`）
- [[AE-制作卡通像素眼泪效果 `[需插件 Trapcode Form]`]] — 卡通方块像素眼泪贴图驱动（附原生像素化替代）（`Trapcode Form` · `03:05`）
- [[AE-制作 MC 方块风卡通立体地图]] — MC 方块风非洲卡通立体地图（高度图置换）（`Trapcode Mir` · `04:21`）
- [[AE-抽象生长转场]] — 马赛克叠化驱动 Mir 抽象立体像素生长转场（`Trapcode Mir` · `06:41`）
- [[AE-卡通线条（强透视双眼圆环隧道） Cartoon Perspective]] — 强透视双眼圆环隧道（含纯原生 3D index 替代）（`Trapcode EchoSpace` · `02:47`）
- [[AE-水彩墨条流动]] — 水彩墨条多系统父子拖尾与时间取样染色（`Trapcode Particular` · `06:19`）
- [[AE-卡通星星转场]] — 卡通四芒星精灵渐变上色与白描边转场（`Trapcode Particular` · `04:15`）
- [[AE-制作武器粒子流光]] — 武器轮廓粒子流光与拖尾辉光（`Trapcode Particular` · `09:37`）
- [[AE-制作粒子驱动音频]] — 音频振幅驱动 3D 粒子阵列波形（`Trapcode Form / Trapcode Sound Keys` · `10:33`）
- [[AE-绚丽圣诞树粒子]] — 绚丽发光圣诞树螺旋粒子与光学耀斑（`Trapcode Particular / Optical Flares` · `08:56`）
- [[AE-粒子圣诞树制作]] — 3D 螺旋路径发射粒子圣诞树（`Trapcode Particular` · `08:54`）
- [[AE-制作乒乓球火焰光晕与粒子拖尾特效]] — 乒乓球高速拖尾光斑与击球迸发粒子（`Trapcode Particular / Optical Flares` · `02:17`）
- [[AE-制作飞舞的门票动画]] — 3D 空间飞舞旋转门票精灵粒子群（`Trapcode Particular` · `05:43`）

### 04 · Superluminal Stardust 节点粒子（8 份）
> 多节点拓扑、路径变形、Volume 流体与 3D 阵列

- [[AE-分裂动画]] — 翅膀分裂拖尾动画（13 节点拓扑 + 窗口产卵）（`Superluminal Stardust` · `09:16`）
- [[AE-能量流动特效]] — 路径变形能量流带（500×3000 烟雾贴图 + Deep Glow）（`Superluminal Stardust / Deep Glow` · `07:33`）
- [[AE-3D 空间胶卷飞舞]] — 3D 空间胶卷飞舞与 Replica 阵列（景深虚化）（`Superluminal Stardust` · `11:28`）
- [[AE-剑流汇聚制作]] — 多重青铜剑流螺旋汇聚（路径灯序与双开定向纠偏）（`Superluminal Stardust` · `10:31`）
- [[AE-卡通眼泪汪汪效果]] — 3D Volume 液态泪柱（IOR 1.333）+ 原生焦散合成（`Superluminal Stardust` · `07:47`）
- [[AE-指纹转场 → 3D 档案箱群与浮现红指纹地面]] — 指纹转场 → 3D 档案箱群与浮现红指纹地面（12 节点）（`Element 3D / Superluminal Stardust` · `22:15` · `附参数表`）
- [[AE-真 3D 盘绕文字流动]] — 灯光路径变形 3D 双面交错盘绕文字丝带（`Superluminal Stardust` · `06:01`）
- [[AE-制作崩坏底片运动]] — 《崩坏》风 Stardust 底片空间运动（`Superluminal Stardust` · `09:15`）

### 05 · 物理、流体与专精插件/扩展（19 份）
> RealFlow / Physic3D / PhysicDesk / Newton 4 / Plexus / BAO Boa / Fluxion 等

- [[AE-文字牵线（木偶吊线）制作指南]] — 木偶吊线 / 文字 3D 牵线联动（附原生 createPath 替代）（`Plexus` · `03:39`）
- [[AE-遮罩驱动粒子流动]] — Fluxion v1.1 遮罩矢量场曲线粒子流动（防崩实核）（`Fluxion` · `05:02`）
- [[AE-等距箭头线条迷宫]] — 等距箭头线条迷宫解谜动画（BAO Boa / Trim Paths 替代）（`BAO Boa` · `05:30`）
- [[AE-迷宫生长动画]] — 双层水波电路迷宫生长（mazeFX + AutoFill 突破 5 点）（`MazeFX / AutoFill` · `07:12`）
- [[AE-文字歌词动效变形]] — 歌词文字拆分变形与拖尾连线（含原生替代）（`TextExploder / Super Morphings` · `04:16`）
- [[AE-风格化 3D 文字碰撞效果]] — 文字拆字母 3D 刚体碰撞掉落与油画风格化（`Physic3D / Video Gogh` · `06:36`）
- [[AE-制作卡通绳索文字]] — 弹性绳索悬挂卡通文字坠落摆动（`PhysicDesk` · `03:22`）
- [[AE-9块9创意转场]] — 折纸鸽子 3D 翻转创意转场（Extended 预设）（`Transformer` · `01:44`）
- [[AE-制作卡通字母掉落]] — 卡通问号字母线发射物理掉落堆积（`PhysicDesk` · `03:10`）
- [[AE-创意文字动画]] — 拆解文字 3D 拧发条 + 逐节生长 + 刚体坍塌（`Newton 4` · `09:32`）
- [[AE-制作卡通 3D 流动胶卷效果]] — 3D 扭转彩斑卡通胶卷流动与硬边白投影（`BAO Boa` · `05:39`）
- [[AE-炸金硬币掉落特效]] — 金币/金属方块爆裂飞散（E3D + 物理）（`Physic3D / Element 3D` · `09:53`）
- [[AE-制作方舟液体环绕特效]] — 《明日方舟》风液体环绕流体模拟（`Element 3D / RealFlow` · `04:51`）
- [[AE-制作酒鬼女神酒杯洒水]] — 酒杯液体倾泻洒水流体与玻璃材质（`Element 3D / RealFlow` · `05:46`）
- [[AE-螺旋水流环绕效果]] — 螺旋上升水流模拟与 E3D 折射渲染（`RealFlow / Element 3D` · `04:02`）
- [[AE-MC 风格三维破碎效果]] — MC 像素方块 3D 刚体破碎坍塌（`Physic3D` · `06:19`）
- [[AE-流浪地球3 翻转动画 3.0]] — 《流浪地球3》风遮罩翻转标题 3.0（`Cut By Mask` · `04:03`）
- [[AE-酒鬼女神OP 双面硬币掉落与刚体堆砌]] — 《酒鬼女神》OP 硬币 3D 物理掉落堆积（`Physic3D` · `10:35`）
- [[AE-制作地面幻术螺旋]] — 地面错觉螺旋透视投射（BR Projection）（`BR Projection / Element 3D` · `03:56`）

---

## 🧩 笔记模板快捷入口

- [[模板-AE特效案例]] — 整理新看到的 AE 教程或自创特效
- [[模板-PR剪辑实战]] — 记录 PR 剪辑、调色、混音技巧
- [[模板-剪映技巧]] — 记录剪映高频出片套路与包装模板
- [[模板-个人实战随手记]] — 随手记项目复盘、灵感与踩坑