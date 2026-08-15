# 教材小四门完整学习视频 Skill

这是一个可安装到 Codex 的视频自动化 Skill，用于在 `knowledge-paper-template` 项目中生成“教材小四门完整学习视频模板 v1”竖屏学习视频。

模板覆盖四门固定教材：人民教育出版社七年级上册《中国历史》、人民教育出版社七年级上册《生物学》、人民教育出版社七年级上册《道德与法治》、湖南教育出版社七年级上册《地理》。流程覆盖按课程序列选课、教材核验、第二来源交叉核验、单知识点脚本、可编辑 HTML/SVG 图解、豆包中文旁白、1080x1920 MP4 渲染、六类人工 QA、SHA 绑定 layout approval、最终发布状态确认，以及视频号/小红书发布文案生成。

## 适合谁

- 想把小升初四门衔接内容做成每日短视频的内容创作者。
- 想复用固定模板批量生成教材同步讲解视频的家长、老师或教研人员。
- 想让 Agent 按严格 QA 门禁生成历史、生物学、道德与法治、地理视频的开发者。

## 仓库内容

- `skills/make-textbook-four-subject-study-video/`：可安装的 Codex Skill。
- `docs/TUTORIAL.zh-CN.md`：中文版完整流程教程。
- `docs/INSTALL.zh-CN.md`：Agent 直接安装、手动安装、软链接安装、ZIP 安装和 GitHub 发布说明。
- `docs/TITLE-IDEAS.zh-CN.md`：10 个面向小升初孩子和家长的选题标题。
- `docs/TWEET.zh-CN.md`：可直接发布的简短推文。
- `docs/CANVA-X-COVER.md`：Canva / X 文章封面设计说明。
- `assets/x-cover.html`：1500x600、5:2 的 X 封面源文件。
- `examples/day005/`：DAY005 四门示例成片、校验和和发布文案。

## 快速安装

发布到 GitHub 后，在 Codex 中可以直接说：

```text
请用 $skill-installer 从 GitHub 安装这个 Skill：
https://github.com/<owner>/textbook-four-subject-study-video-skill

安装后使用 $make-textbook-four-subject-study-video 生成教材小四门下一课视频。
```

也可以手动复制：

```bash
git clone https://github.com/<owner>/textbook-four-subject-study-video-skill.git
mkdir -p ~/.codex/skills
cp -R textbook-four-subject-study-video-skill/skills/make-textbook-four-subject-study-video ~/.codex/skills/
```

完整安装说明见 `docs/INSTALL.zh-CN.md`。

## 使用方式

在 Codex 中提出类似请求：

```text
使用 $make-textbook-four-subject-study-video 生成教材小四门下一课 MP4，四门各一条，完成教材核验、豆包配音、六类 QA、DAY 编号和发布文案。
```

指定某一天：

```text
使用 $make-textbook-four-subject-study-video 生成教材小四门 DAY006，按 curriculum-series.json 的 seriesOrder=6 选课，不要跳课。
```

返修某条：

```text
地理这条 summary-layout 字幕太靠下，请修复后重跑受影响下游产物，并重新做 SHA 绑定 QA。
```

## 示例成片

DAY005 示例文件在 `examples/day005/`：

- 中国历史：第5课《动荡变化中的春秋时期》，60.4s。
- 生物学：1.2.3《动物细胞》，57.0s。
- 道德与法治：第5课《和谐的师生关系》，60.0s。
- 地理：2.2《地球的运动》，60.0s。

详见 `examples/day005/README.md`。

## 发布前提醒

- 不要把 `.env.local`、API Key、未公开教材扫描件或项目中间产物提交到 GitHub。
- 本仓库示例 MP4 每条约 6-7 MB，小于 GitHub 单文件 100 MB 限制。
- 教材、出版社资料和第三方电子教材页面可能有版权与使用限制。公开视频中请只使用你自己生成的讲解画面，并保留必要来源说明。
- 如果希望别人自由复用，请在发布前补充开源许可证；如果不希望商业使用，请选择更合适的许可证。

