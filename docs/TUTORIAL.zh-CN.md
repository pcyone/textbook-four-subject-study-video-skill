# 中文教程：自动化生成教材小四门完整学习视频

## 1. 这个 Skill 做什么

`make-textbook-four-subject-study-video` 用来复用已锁定的“教材小四门完整学习视频模板 v1”，自动生成面向小学六年级升初一暑假学习者的竖屏 MP4。

固定四门：

- 中国历史：人民教育出版社七年级上册。
- 生物学：人民教育出版社七年级上册。
- 道德与法治：人民教育出版社七年级上册。
- 地理：湖南教育出版社七年级上册。

固定模板：

- 1080x1920，30fps，9:16。
- 暖色纸张拼贴风。
- 可编辑 HTML/SVG 知识图解。
- cue-driven 揭示顺序。
- 一条视频只讲一个知识点。
- 不强制 30 秒，按准确内容和自然旁白决定时长。

## 2. 选课规则

选课必须来自项目内的 `content/curriculum-series.json`，不能靠记忆、不能跳课、不能重复。

- “第 N 天 / 第 N 课时”：四门分别选择 `seriesOrder=N`。
- “下一课”：选择每门最小的、尚未形成合格 release 的 `seriesOrder`。
- 同一天四门共用同一个 `DAYNNN` 编号。
- 同一天重跑必须恢复 ledger 中同一 DAY、同一批 topicId、同一批 slug。
- 只有四门全部 `ready-for-publish` 且最终验证通过，才推进下一个 DAY。

推荐维护 ledger：

```text
content/curriculum/four-subject-automation-ledger.json
```

ledger 至少记录：

- 北京时间日期。
- DAY 编号。
- 四门 `topicId` / `slug`。
- 当前阶段。
- final MP4 绝对路径。
- SHA-256。
- QA 与 verify 状态。

## 3. 内容脚本怎么写

每条视频只绑定一个 `topicId` 和一个可复述核心结论。

每门都要记录：

- `elementaryEntry`：小学已有经验或问题入口。
- `targetKnowledgePoint`：本条唯一核心知识点。
- `outOfScope`：明确不讲什么，防止内容失控。

推荐结构：

```text
小学经验或问题
→ 定义或背景
→ 证据、机制或步骤
→ 例子或辨析
→ 必要边界
→ 核心结论
```

每个 cue 只承担一个认知任务。旁白、字幕、画面标签和图解必须讲同一个事实。

## 4. 来源核验

每课至少两个可追溯来源交叉核验，其中一个必须直接核验配置教材或出版社材料。

四门门禁：

- 中国历史：核验年代、地点、人物、事件顺序、因果表述、教材分期，不混用不同遗址或不同时期证据。
- 生物学：核验术语、结构功能、观察或实验顺序、安全边界、条件与例外，避免绝对化。
- 道德与法治：核验教材概念、生活情境、价值辨析、行为边界，不把建议行为说成保证结果。
- 地理：核验地图目的、方向、尺度、单位、空间范围、数据年份和来源，区分自转/公转等尺度边界。

直接核验失败时停止，不猜。

## 5. 视觉图解

模板 v1 的视觉契约不能改：

- 保持暖色纸面、层叠卡片、手作感线条。
- 保持顶部学科标识、章节标题、主视觉区、底部字幕、来源层和 summary 区。
- 连接线和箭头必须在卡片与文字下层。
- 先出现对象，再出现过程，标签晚 6-10 帧，最后出现结论。
- 章节最后 12 帧不新增主要信息。
- summary 只呈现一个核心结论和来源。

## 6. 旁白与动态时长

不要硬压成 30 秒。先写自然中文旁白，再根据语速、停顿和 cue 余量决定帧数。

每条一般使用：

- 5-9 个连续 cues。
- 3-5 个连续 chapters。
- 每个 cue 不少于 3 秒。
- 章节边界必须落在 cue 边界。
- 从 frame 0 到 `durationInFrames` 无缝覆盖。

使用项目最新豆包配置生成中文旁白。不要把 API Key 写入 Skill 或仓库。

如果 voice gate 失败，正确做法是延长对应 cue，并顺延后续 cue 和 chapter 边界；不要硬加速。

## 7. 生产命令

先 dry-run：

```bash
/Users/ryanpeng/.codex/skills/make-textbook-four-subject-study-video/scripts/release-four-subject.sh <slug> --dry-run
```

通过后设置内容审核状态，再正式生产：

```bash
/Users/ryanpeng/.codex/skills/make-textbook-four-subject-study-video/scripts/release-four-subject.sh <slug>
```

脚本会执行内容验证、模板验证、类型检查、豆包配音、voice gate、Remotion 渲染、导出、技术 QA 和 summary QA。

## 8. 六类人工 QA

每条视频必须逐张检查六类 QA 图：

- `contact`
- `visual-layout`
- `lower-layout`
- `all-cues`
- `transitions`
- `summary-layout`

检查内容：

- 事实是否正确。
- 字幕、标签、来源是否一致。
- 揭示顺序是否提前透答案。
- 主视觉区和底部字幕是否越界。
- 转场是否有残留或黑帧。
- summary 是否只写一个核心结论。

注意：四门批量生产时，summary-sheet 和 layout approval 要串行执行，因为它们会写共享 QA JSON。

## 9. 发布状态与最终验证

只有满足下面条件才算完成：

- `contentStatus=approved`
- `releaseStatus=ready-for-publish`
- layout approval 绑定当前 MP4 SHA-256。
- `verify-four-subject.sh <slug>` 通过。

最终验证：

```bash
/Users/ryanpeng/.codex/skills/make-textbook-four-subject-study-video/scripts/verify-four-subject.sh <slug>
```

四门都通过后，ledger 才能推进到下一 DAY。

## 10. 发布文案

四门同一个 DAY 分别生成视频号和小红书文案。

文案必须写入真实教材课名和本条核心知识点，不能使用“今天讲一个重点”这种空泛占位符。

建议固定栏目：

- 中国历史：历史事件、重要人物、时间线梳理、考点归纳。
- 生物学：生命现象、结构功能、观察边界、考点归纳。
- 道德与法治：教材概念、生活情境、价值辨析、行为边界。
- 地理：地图模型、空间关系、自然现象、尺度边界。

