---
title: "Knap 模板渲染技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "knap"]
categories: ["技能收录"]
summary: "用 Knap CLI 把模板加 JSON 或 CSV 数据渲染成 Markdown 笔记，支持批量生成。"
cover:
  image: "images/posts/skill-knap/cover.svg"
  alt: "Knap 模板渲染技能 封面图"
  caption: "标题图"
---

## 技能总结

Knap 是一套用 Knap CLI 从模板与结构化数据渲染 Markdown 的技能。模板里写 `{{ 变量 }}` 取值、`|` 用过滤器、`{% ... %}` 写逻辑，数据用 JSON 对象传入。需要 Node.js 20 或更高版本；没装时可用 `npm install -g knap` 安装，或用 `npx knap` 直接跑。工具不可用或返回错误时，不要声称模板已渲染成功。

## 技能目的

把结构化数据（JSON、CSV）按固定模板批量变成格式统一的 Markdown 笔记，比如把一批文章数据、把网页提取结果套进笔记模板，而不是一篇篇手工复制粘贴。

## 技能作用

- **渲染（render）**：模板来源三选一（文件、`-t` 内联、标准输入），数据来源二选一（`--data` 文件或 `--data-json` 内联 JSON），也可从管道读 JSON（`--data -`），`--set` 覆盖顶层变量；默认输出到标准输出，`-o` 写文件（会先建好父目录，渲染成功后覆盖目标）。
- **模板语言**：`{{ title | trim }}` 这类变量与过滤器、`{% if author %}...{% endif %}` 这类逻辑；`yaml_property` 过滤器可生成引号与缩进都正确的 frontmatter 属性；通过 CLI 自带的离线参考查语言细节（`knap help syntax` / `knap help filters` / `knap help filter date` / `knap help tags` / `knap help tag for`）。
- **校验（validate）**：`knap validate template.md` 只检查语法、过滤器名与静态参数，不检查变量是否存在与运行时值，运行时问题要用真实数据渲染一次来确认。
- **批量（batch）**：按 CSV 每行、JSON 数组每项或文件夹里的每个 JSON 文件生成一个文件，`--filename '{{ title | safe_name }}.md'` 定文件名模板；`--dry-run` 只校验并列出输出路径不写文件；已存在的文件要加 `--overwrite` 才会覆盖；一批里重名即使加 `--overwrite` 也是错误。
- **Defuddle 联动**：把网页提取成 JSON 后直接管道进 Knap 渲染成笔记，Defuddle 的 `title`、`content` 等属性直接变成模板变量。

## 技能使用方法

1. 先跑 `knap --help` 检查工具是否可用；没装就按上面方式安装或用 `npx knap`。
2. 写模板文件，变量用 `{{ }}`，frontmatter 用 `yaml_property` 生成。
3. 先 `knap validate` 校验模板，再用真实数据 `knap render` 渲染确认。
4. 数据必须是 JSON 对象，属性名即模板变量名；`--set` 只能覆盖顶层键且值为字符串，嵌套对象、数组、数字、布尔值要走 JSON。
5. 批量生成时文件名模板必须产出单个带扩展名的文件名（不能含目录），数据里的名字用 `safe_name` 处理；不给 `--filename` 时按源 JSON 文件名或按行号（`1.md`、`2.md`……）命名。
6. 渲染出错时退出码为 1，诊断信息在 stderr；警告可以伴随成功输出一起出现。

### 使用流程图

![Knap 模板渲染技能 使用流程图](/blog/images/posts/skill-knap/steps.svg)

## 技能成果展示

技能文件给出的关键示例是与 Defuddle 的联动管道：

```bash
defuddle parse https://example.com/article --md --json \
  | knap render template.md --data - -o note.md
```

以及批量生成的用法（CSV 数据、输出目录、文件名模板、`--dry-run`）。技能文件没有给出渲染前后的对照文本或实测结果，因此这里不编造输出示例。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Knap 模板渲染技能 全流程总结图](/blog/images/posts/skill-knap/summary.svg)
