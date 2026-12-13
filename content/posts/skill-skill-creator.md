---
title: "Skill Creator 技能创作技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "skill-creator"]
categories: ["技能收录"]
summary: "按草稿、测试、评审、改进的循环造技能：有技能与无技能基线对照，用数据说话。"
cover:
  image: "images/posts/skill-skill-creator/cover.svg"
  alt: "Skill Creator 技能创作技能 封面图"
  caption: "标题图"
---

## 技能总结

Skill Creator 是创建新技能、改进已有技能并度量技能表现的技能。核心是一个循环：明确意图、写 SKILL.md 草稿、出测试提示、并行跑“有技能”与“无技能基线”两组测试、让用户定性评审并用断言定量打分、按反馈改写技能、扩大测试集再跑。技能做完后还可以优化 `description` 字段以提高触发准确率。

## 技能目的

让技能不是凭感觉写出来的：每一版都有测试对照与用户评审，改动来自真实反馈而不是猜测，最终产出可反复复用的技能。

## 技能作用

- **意图采集**：先弄清技能要让 Claude 做到什么、何时触发、输出格式是什么、要不要设测试用例；能从对话历史里提取的先提取，缺口再问用户补。
- **写 SKILL.md**：结构是 `name`、`description`（主触发机制，写“何时用”要带上具体场景，措辞可稍“pushy”以对抗触发不足）、可选 `compatibility` 与正文；技能目录结构为 `SKILL.md` 加可选的 `scripts/`、`references/`、`assets/`；三级渐进披露（元数据常驻、SKILL.md 正文触发时加载、配套资源按需加载）；SKILL.md 理想情况下控制在 500 行以内。
- **测试组织**：结果放在技能目录旁的 `<skill-name>-workspace/`，按迭代（`iteration-1/`、…）与测试用例（`eval-0/`、…）分目录；每用例同时跑有技能与基线两组子代理；每跑完一组立即把 token 与耗时记入 `timing.json`。
- **评审与打分**：用 `eval-viewer/generate_review.py` 生成评审页（Outputs 定性看产出、Benchmark 定量看通过率与耗时）；断言要客观可验证，`grading.json` 的每条期望必须用 `text`、`passed`、`evidence` 三个字段；用 `aggregate_benchmark` 汇总出 `benchmark.json` 与 `benchmark.md`；分析员视角要发现不具区分度的断言、高方差用例与时间/token 权衡。
- **描述优化**：生成 20 条触发评测查询（一半应触发、一半不应触发，侧重边界情况），用户审阅后用 `run_loop.py` 跑最多 5 轮优化循环，按留出测试集的分数选最佳描述。
- **沟通注意**：按用户的技术熟悉程度调整措辞；“evaluation”“benchmark”基本可用，“JSON”“assertion”要看用户是否懂再直接用。

## 技能使用方法

1. 明确意图：定技能要做什么、何时触发、输出格式，确认是否设测试用例。
2. 写 SKILL.md 草稿：填 `name`、`description` 与正文，控制在 500 行以内。
3. 出 2–3 个真实测试提示，保存到 `evals/evals.json`，先不写断言。
4. 并行跑测试：每用例同时派有技能与基线子代理，记下 token 与耗时。
5. 起草断言并打分：客观可验证的断言进 benchmark，用评审页让用户看产出与数据。
6. 读反馈再改：按用户反馈改技能，扩大测试集再跑一轮，直到满意为止。

### 使用流程图

![Skill Creator 技能创作技能 使用流程图](/blog/images/posts/skill-skill-creator/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **评审验收**：用户在评审页逐条看过产出并提交反馈；空反馈表示该用例通过。
- **基准验收**：`benchmark.json` 给出每种配置的通过率、时间与 token 的均值与标准差及差值；分析员要标出不具区分度的断言与高方差用例。
- **停止条件**：用户说满意、反馈全部为空、或改进不再有实质进展时停止迭代。
- **描述优化验收**：优化循环按留出测试集的分数选最佳描述，避免在训练集上过拟合。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Skill Creator 技能创作技能 全流程总结图](/blog/images/posts/skill-skill-creator/summary.svg)
