---
name: make-textbook-four-subject-study-video
description: Build and reuse the locked 9:16 “教材小四门完整学习视频模板 v1” in the knowledge-paper-template project for 中国历史（人民教育出版社）、生物学（人民教育出版社）、道德与法治（人民教育出版社）和地理（湖南教育出版社）七年级上册。 Use when the user asks “教材小四门”, “小四门第N天/第N课时”, “继续生成小四门”, “生成历史/生物学/道法/地理下一课”, “重新生成小四门某课”, or wants the approved one-knowledge-point paper-collage workflow with Doubao narration and release QA. Do not use for mathematics, English vocabulary, Chinese poetry, ordinary explanations, or different publishers/grades unless the user explicitly requests a new template version.
---

# 教材小四门完整学习视频

Use the approved Day 3 history, biology, morality-and-law, and geography releases as the current v1 visual, timing, and QA golden set. Change lesson content and topic-specific diagrams; do not redesign the template without an explicit version-bump request.

## Required context

1. Read [references/template-contract.md](references/template-contract.md).
2. Read the project `README.md`, `content/curriculum/template-v1.json`, `content/curriculum/episode-template.json`, `content/category-catalog.json`, `content/curriculum-series.json`, and the target entries in `content/episodes.json`.
3. Default the project root to `/Users/ryanpeng/Documents/短视频相关/knowledge-paper-template`. Respect `TEXTBOOK_FOUR_SUBJECT_PROJECT` when set.
4. Treat the project JSON files as authoritative when this skill and the project differ.

## Route the request

- For “第N天/第N课时”, select each subject’s configured `seriesOrder=N` topic from `curriculum-series.json`; never infer a lesson from memory.
- For “下一天/下一课”, select the smallest configured order not yet represented by a release episode in each requested series.
- If the user names one subject, produce only that subject. If the user says “小四门”, produce one release for all four subjects.
- For an existing draft, resume from the first incomplete source, content, visual, voice, render, or QA gate.
- For regeneration, inspect changed inputs and rebuild every affected downstream artifact; never reuse stale voice, technical QA, or layout approval.
- For status or diagnosis only, inspect files, manifests, reports, hashes, and QA sheets without changing or rerendering media.
- Do not request a new style checkpoint while v1 remains unchanged.

## Establish the lesson accurately

1. Keep the audience fixed to 小学六年级升初一暑假学习者 and the four configured 七年级上册 series.
2. Bind each episode to exactly one `topicId` and one repeatable core conclusion. Use prerequisite experience, evidence, examples, and boundaries only to explain that point.
3. Verify lesson order, terminology, definitions, examples, and scope with at least two traceable sources. One source must directly verify the configured textbook or publisher material.
4. Record `elementaryEntry`, one `targetKnowledgePoint`, and explicit `outOfScope` boundaries.
5. Follow `小学经验或问题 → 定义或背景 → 证据、机制或步骤 → 例子或辨析 → 必要边界 → 核心结论`.
6. Keep one cognitive task per cue. Make screen text, diagram, caption, and narration express the same fact.
7. Keep new content `draft` and `not-rendered` until source review, captions, visuals, and narration pass.

## Apply subject-specific accuracy gates

- For history, verify dates, sites, people, event order, evidence ownership, causal language, and textbook periodization. Do not merge evidence from different sites or imply simultaneous dates without support.
- For biology, verify terminology, structure–function relations, procedure order, safety steps, equipment variants, conditions, and exceptions. Avoid absolute claims when another cause or condition may apply.
- For morality and law, use the current textbook wording and current official sources for laws, policies, institutions, and time-sensitive claims. Distinguish value guidance from guaranteed outcomes.
- For geography, verify map purpose, direction, scale, units, spatial range, data year, and source. Distinguish a map’s purpose/type from its digital or paper medium.
- Stop and report the unresolved point instead of guessing when direct textbook verification is unavailable.

## Build the content-driven visual

1. Preserve 1080×1920, 30fps, warm layered paper collage, restrained colors, editable HTML/SVG diagrams, headers, captions, sources, summary, and progress hierarchy.
2. Select a semantic `visualSpec` rather than copying a previous lesson’s labels. Keep the explanation visually continuous across adjacent cues and chapters.
3. Reveal the object first, then the process, then labels 6–10 frames later, then the conclusion. Do not reveal an answer or conclusion before its narration.
4. Put connectors, arrows, and dotted lines behind cards and text. Keep every title, label, caption, source, takeaway, and summary within its safe area.
5. Add no new main information during the final 12 frames of a chapter. Reserve the final summary window for the one core conclusion and source layer.

## Derive timing and narration

1. Do not force 30 seconds. Derive cue lengths and total frames from accurate content, natural narration, and necessary pauses.
2. Use 5–9 continuous cues and 3–5 continuous chapters. Make every chapter boundary match a cue boundary and cover exactly `durationInFrames` from frame 0.
3. Generate cue-by-cue narration with the latest project Doubao configuration. Never print or copy API secrets into project or skill files.
4. Run the project voice gate. If any speech-rate, post-tempo, or cue-tail constraint fails, extend the cue and shift all downstream cue and chapter boundaries; do not force additional acceleration.

## Produce and inspect

1. Run `scripts/release-four-subject.sh <slug> --dry-run` and inspect the preflight result.
2. Approve the researched content, then run the script without `--dry-run`. It validates content and template bindings, type-checks, generates narration, renders, exports, and creates technical and summary QA artifacts.
3. Inspect all six sheets for every release: contact, visual-layout, lower-layout, all-cues, transitions, and summary-layout.
4. Check every fact, caption, label, source, reveal state, chapter transition, and final summary for overflow, overlap, premature information, stale content, or black frames.
5. For a four-subject batch, run summary-sheet generation and layout approval sequentially because they update shared QA JSON files.
6. Only after manual inspection, set `contentStatus` to `approved` and `releaseStatus` to `ready-for-publish`, record SHA-bound layout approval, then run `scripts/verify-four-subject.sh <slug>`.

## Preserve template v1

Treat `content/curriculum/template-v1.json` as the machine contract and its reference releases as golden artifacts. Keep the internal ID `curriculum-one-point-content-driven-v1` unchanged. A change to subject set, publisher, audience, daily production unit, one-point policy, canvas, voice limits, visual timing, or QA gates requires v2 and explicit user approval.

## Completion standard

Report completion only when:

- topic order, textbook edition, facts, examples, boundaries, and narration pass source review;
- content, template, type, and voice gates pass with current files;
- the final MP4 is 1080×1920 H.264/yuv420p at 30fps with AAC 48kHz stereo, full decode, exact frames, compliant loudness, and compliant true peak;
- all six QA sheets pass manual inspection and the approval matches the current MP4 SHA-256;
- `scripts/verify-four-subject.sh <slug>` passes;
- the final response reports the subject, lesson, duration, absolute release path, and QA result.
