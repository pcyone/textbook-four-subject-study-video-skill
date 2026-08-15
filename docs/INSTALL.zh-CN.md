# 安装与发布说明

## 方式一：Agent 直接安装

适合已经在使用 Codex 的用户。

发布到 GitHub 后，在 Codex 中输入：

```text
请使用 $skill-installer 从 GitHub 安装这个 Skill：
https://github.com/<owner>/textbook-four-subject-study-video-skill

安装后用 $make-textbook-four-subject-study-video 生成教材小四门下一课视频。
```

如果只想安装仓库里的 Skill 子目录，可以说明：

```text
请安装仓库中的 skills/make-textbook-four-subject-study-video 到 ~/.codex/skills。
```

安装完成后，用下面的话触发：

```text
使用 $make-textbook-four-subject-study-video 生成教材小四门下一课 MP4，四门各一条，完成教材核验、豆包配音、六类 QA、DAY 编号和发布文案。
```

## 方式二：手动安装

```bash
git clone https://github.com/<owner>/textbook-four-subject-study-video-skill.git
mkdir -p ~/.codex/skills
cp -R textbook-four-subject-study-video-skill/skills/make-textbook-four-subject-study-video ~/.codex/skills/
```

然后重启 Codex，或开启一个新任务，让 Codex 重新发现 Skill。

## 方式三：开发者软链接安装

适合想修改 Skill 并立即试用的人。

```bash
git clone https://github.com/<owner>/textbook-four-subject-study-video-skill.git
mkdir -p ~/.codex/skills
ln -s "$(pwd)/textbook-four-subject-study-video-skill/skills/make-textbook-four-subject-study-video" ~/.codex/skills/make-textbook-four-subject-study-video
```

以后修改仓库中的 Skill 文件，Codex 读取的就是同一份内容。

## 方式四：ZIP 安装

1. 在 GitHub 下载仓库 ZIP。
2. 解压。
3. 把 `skills/make-textbook-four-subject-study-video` 复制到 `~/.codex/skills/`。
4. 重启 Codex 或开启新任务。

## 项目依赖

这个 Skill 是工作流 Skill，不是完整视频引擎。它依赖一个本地视频项目，默认路径为：

```text
/Users/ryanpeng/Documents/短视频相关/knowledge-paper-template
```

别人使用时，可以准备同结构项目，并通过环境变量指定路径：

```bash
export TEXTBOOK_FOUR_SUBJECT_PROJECT="/path/to/knowledge-paper-template"
```

项目至少需要包含：

- `content/curriculum/template-v1.json`
- `content/curriculum/episode-template.json`
- `content/category-catalog.json`
- `content/curriculum-series.json`
- `content/episodes.json`
- Remotion / Node 渲染环境。
- `scripts/validate-content.mjs`
- `scripts/validate-curriculum-template.mjs`
- `scripts/validate-curriculum-voice.mjs`
- `scripts/validate-curriculum-release.mjs`
- `scripts/generate-doubao-narration.mjs`
- `scripts/qa-curriculum-summary.mjs`
- `scripts/approve-curriculum-layout.mjs`
- `.env.local` 中可用的豆包中文 TTS 配置。

不要把 `.env.local` 上传到 GitHub。

## 验证 Skill

如果本机有 Codex 系统 Skill 验证脚本，可以运行：

```bash
python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py ~/.codex/skills/make-textbook-four-subject-study-video
```

看到 `Skill is valid!` 即表示结构有效。

## GitHub 发布命令

本地第一次创建 GitHub 仓库时：

```bash
cd /Users/ryanpeng/Documents/短视频相关/textbook-four-subject-study-video-skill
git init
git branch -M main
git add README.md docs assets examples skills .gitignore
git commit -m "Publish four-subject textbook video skill package"
gh auth login -h github.com
gh repo create textbook-four-subject-study-video-skill --public --source=. --remote=origin --push
```

如果 GitHub 仓库已经存在：

```bash
cd /Users/ryanpeng/Documents/短视频相关/textbook-four-subject-study-video-skill
git remote add origin git@github.com:<owner>/textbook-four-subject-study-video-skill.git
git push -u origin main
```

如果示例视频未来超过 GitHub 单文件限制，改用 Git LFS：

```bash
git lfs install
git lfs track "*.mp4"
git add .gitattributes examples/*.mp4
git commit -m "Track videos with Git LFS"
```

当前四条示例 MP4 每条约 6-7 MB，可以直接提交。

