---
title: "Better UI 界面打磨技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "better-ui"]
categories: ["技能收录"]
summary: "界面抛光的精确数值：圆角、光学对齐、阴影、图标状态，错 0.05 也是错。"
cover:
  image: "images/posts/skill-better-ui/cover.svg"
  alt: "Better UI 界面打磨技能 封面图"
  caption: "标题图"
---

## 技能总结

Better UI 是一套界面打磨技能，只管表面与图标的精确值：圆角、光学对齐、阴影、图标状态。它只在底层交互已经没问题之后才适用，打磨发现永远压不过坏掉的交互。文件里的值是精确值、不是可约数的范围：`oklch(0 0 0 / 0.1)` 的描边不是 0.15，1.5px 的描边不是 2px；光学微调与同心 padding 截断是例外，起点靠眼睛判断。分工明确：文字排版归 better-typography，触摸区、键盘、ARIA 与减弱动效归 better-accessibility，分组、间距、断点与空间 RTL 归 better-layout，颜色 token 与对比度测量归 better-colors，动效归 better-motion。

## 技能目的

把"看起来差不多"变成"数值上就是对的"：嵌套圆角按公式算、阴影与边框各司其职、图标描边跟随字重、hover 只在能 hover 的设备上生效。项目已有且一致的约定（如无阴影风格）是偏好、不是问题；同一细节在项目里做了两种样子才是问题。

## 技能作用

- **嵌套圆角公式**：可见等距嵌套时，外圆角 = 内圆角 + padding + 边框宽；padding 超过 24px 或刻意不对称时按独立表面处理，各用各的圆角 token。
- **光学对齐**：几何居中看着偏时靠眼睛微调，如按钮图标侧少 2px padding、播放三角向尖端移、不对称字形直接修 SVG。
- **阴影与边框分工**：只为制造深度而存在的边框换成分层透明 box-shadow；分隔线、表格、选中态与表单输入保留边框；强制颜色模式下去掉所有阴影，所以阴影环下要留 `border: 1px solid transparent` 保底。
- **图片描边**：内容图加 1px 描边、内缩 1px，浅色模式 `oklch(0 0 0 / 0.1)`、深色模式 `oklch(1 0 0 / 0.1)`，不用近黑、 tint 中性色或强调色；透明 artwork（如 logo 与插画）跳过。
- **hover 限定**：hover 样式放 `@media (hover: hover)` 后；Tailwind 4 的 hover 已编译进该查询，Tailwind 3 没有；自定义按下态时设 `-webkit-tap-highlight-color: transparent`。
- **滚动 containment**：可滚动的对话框、抽屉、菜单与侧边栏加 `overscroll-behavior: contain`，滚到底不带走身后页面。
- **图标规则**：描边随旁边文字字重变化，400 时 1.5px、700 时 2.5px；一个表面只用一套图标库；图标用 currentColor、状态走 CSS 颜色与透明度，不用多份资产；默认描边、填充表示激活；RTL 下只镜像跟随阅读方向的图标。
- **收尾对照表**：六类常见问题与对应修复，逐项核对。

## 技能使用方法

1. 先确认底层交互没问题：打磨发现绝不压过坏掉的交互。
2. 按 `surfaces.md` 的配方核对嵌套圆角、阴影、光学对齐与图片描边。
3. 按 `icons.md` 核对图标：描边随字重（400 对应 1.5px，700 对应 2.5px）、currentColor、RTL 只镜像方向性图标。
4. hover 样式放 `@media (hover: hover)` 后；可滚动浮层加 `overscroll-behavior: contain`。
5. 强制颜色模式下保留 `border: 1px solid transparent`，保证阴影消失后仍有边缘。
6. 收尾对照 "Before you finish" 表逐项查；无浏览器时从代码读每个状态，有浏览器时双主题逐状态走查，未跑的检查记 Not verified。

### 使用流程图

![Better UI 界面打磨技能 使用流程图](/blog/images/posts/skill-better-ui/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **收尾对照表**：父子同圆角、只有阴影环没有边框、图片用了 palette 描边、图标里写死 fill/stroke、hover 没包进媒体查询、滚动容器缺 overscroll-behavior 六项逐项查。
- **验证方式**：无浏览器时从代码读每个状态（悬停、按下、选中、加载、空态）；有浏览器时双主题逐状态走查；没跑的检查记 Not verified。
- **独立评审格式**：单独评审时按 `reporting.md` 的严重度阶梯与格式报告。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Better UI 界面打磨技能 全流程总结图](/blog/images/posts/skill-better-ui/summary.svg)
