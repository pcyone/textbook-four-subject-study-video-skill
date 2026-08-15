# 教材小四门完整学习视频模板 v1 契约

## Canonical project

- Default root: `/Users/ryanpeng/Documents/短视频相关/knowledge-paper-template`
- Human-facing name: `教材小四门完整学习视频模板 v1`
- Internal template ID: `curriculum-one-point-content-driven-v1`
- Machine contract: `content/curriculum/template-v1.json`
- Episode scaffold: `content/curriculum/episode-template.json`
- Topic manifest: `content/curriculum-series.json`
- Audience: 小学六年级升初一暑假学习者

The project JSON contract is authoritative when this reference and the project differ. Keep the internal template ID unchanged for v1 compatibility.

## Locked subjects

| Subject | Series ID | Publisher | Volume |
|---|---|---|---|
| 中国历史 | `chinese-history-pep-7a` | 人民教育出版社 | 七年级上册 |
| 生物学 | `biology-pep-7a` | 人民教育出版社 | 七年级上册 |
| 道德与法治 | `morality-law-pep-7a` | 人民教育出版社 | 七年级上册 |
| 地理 | `geography-hnep-7a` | 湖南教育出版社 | 七年级上册 |

Use only topics present in the matching series. Numbered lessons, sections, activities, and inquiry-practice entries follow the manifest order exactly.

## Production unit and topic selection

- Produce one video per requested subject per production day.
- Bind one video to one `topicId` and one core knowledge point.
- For Day or Lesson N, use `seriesOrder=N` in each requested series.
- For “next”, use the smallest configured order not yet represented by an episode release.
- Treat section titles and textbook activities as entry points only when the manifest defines them as topics.
- Do not replace a missing textbook topic with a remembered or web-invented lesson.

## Episode binding

Every v1 episode includes:

```json
{
  "episodeFormat": "content-driven",
  "visualTiming": "cue-driven",
  "curriculumTemplate": {
    "templateId": "curriculum-one-point-content-driven-v1",
    "templateVersion": 1,
    "contentStatus": "draft",
    "releaseStatus": "not-rendered"
  }
}
```

Also provide a unique slug and composition ID, explicit total frames, complete curriculum metadata, titles, one-sentence summary, palette, cues, chapters, visual specifications, source label, and traceable sources with `supports` descriptions.

Set content to `approved` only after direct textbook verification, a second reliable cross-check, narration/caption alignment, and subject-specific accuracy review. Set release to `ready-for-publish` only after technical QA, six-sheet manual inspection, and current SHA-bound approval.

## Locked learning structure

- Order: prior experience or question → definition/background → evidence/mechanism/procedure → example/comparison → necessary boundary → core conclusion.
- Use 5–9 cues and 3–5 chapters.
- Keep every cue at least 3 seconds.
- Cover the exact total duration continuously from frame 0 with no gaps or overlaps.
- Match every chapter boundary to a cue boundary.
- Use one cognitive task per cue and one repeatable conclusion per episode.
- Review scope below 25 seconds or above 120 seconds; do not automatically pad or truncate.

## Subject-specific review

### 中国历史

- Check dates, periodization, people, sites, event order, causal wording, and which evidence belongs to which site.
- Separate “earlier/later”, “simultaneous”, and “long-term interaction” precisely.
- Do not turn an interpretation into a textbook fact without labeling the inference.

### 生物学

- Check terminology, structure–function, experimental or observational sequence, safety, equipment variation, conditions, and exceptions.
- Use qualified wording such as “有助于” when the result is not automatic or exclusive.
- Keep the procedure order identical in narration, captions, and visuals.

### 道德与法治

- Match the current textbook’s key terms and progression.
- Verify current laws, policies, institutions, and dates against official sources.
- Do not present learning, effort, or a recommended behavior as a guaranteed outcome.

### 地理

- Check map purpose, direction, legend, scale, units, spatial range, data year, and source.
- Distinguish map purpose/type from paper or electronic medium.
- Match local, regional, and global detail to the stated task.

## Visual and timing contract

- Canvas: 1080×1920, 30fps, 9:16.
- Style: warm layered paper collage with editable HTML/SVG knowledge graphics.
- Timing: cue-driven; object first, process next, labels after 6–10 frames, conclusion last.
- Connectors remain below cards and text and never cross readable copy.
- Keep headings, cards, captions, takeaways, sources, and summary inside their safe areas.
- Add no new main information in the final 12 frames of a chapter.
- Use the final summary window only for the core conclusion and source layer.

## Voice and release gates

- Use the latest project Doubao Chinese voice configuration without exposing credentials.
- Enforce the current machine contract’s provider speech-rate, post-tempo, cue-tail slack, loudness, and true-peak limits.
- If a voice cue fails, extend timing and shift downstream boundaries before regenerating.
- Require H.264/yuv420p, 1080×1920, 30fps, AAC 48kHz stereo, exact frames, and full decode.
- Require contact, visual-layout, lower-layout, all-cues, transitions, and summary-layout sheets.
- Bind manual layout approval to the current final MP4 SHA-256. Any rerender invalidates prior approval.

## Golden references

The machine contract’s `referenceReleases` array is the source of truth for paths, durations, and hashes.

- Day 1 remains a legacy fixed-timing compatibility set.
- Day 2 is the first content-driven reference set and happens to be 30 seconds.
- Day 3 is the preferred variable-duration visual and timing set: history 58 seconds, biology 55 seconds, morality-and-law 65 seconds, and geography 55 seconds.

Do not copy lesson-specific facts, labels, or timings from a golden release into a new topic.

## Deterministic commands

```bash
/Users/ryanpeng/.codex/skills/make-textbook-four-subject-study-video/scripts/release-four-subject.sh <slug> --dry-run
/Users/ryanpeng/.codex/skills/make-textbook-four-subject-study-video/scripts/release-four-subject.sh <slug>
/Users/ryanpeng/.codex/skills/make-textbook-four-subject-study-video/scripts/verify-four-subject.sh <slug>
```

For a four-subject batch, process content and rendering as resources permit, but update `out/qa/report.json`, generate summary sheets, and write layout approvals sequentially to avoid shared-file races.

Treat v1 as locked. Changing the subject set, publishers, audience, production unit, one-point rule, canvas, timing policy, voice limits, or QA gates requires v2 and explicit user approval.
