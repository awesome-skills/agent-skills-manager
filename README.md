# Agent Skills Manager

[English](README.en.md)

管理 Codex、Claude Code、Pi、OpenCode 和 Hermes 的本地 Skills。共享源可以是目录或开发仓库。每个客户端可以同时使用整目录链接、单项链接和独立副本。

## 使用

将本仓库放入客户端可发现的 Skills 目录，或从现有目录链接到本仓库。使用 `$agent-skills-manager` 并说明目标客户端和 Skill，例如：

- 检查某个 Skill 在不同客户端实际指向哪里，列出版本差异。
- 将一个 Skill 安装到指定客户端，保留其他客户端的独立配置。
- 移除本地安装，保留源仓库，检查是否会被后续同步装回。

## 同步 Hermes 独立副本

在本仓库运行。需要 Bash 和 rsync。源为 `~/.agents_skills`，目标为 `~/.hermes/skills`。将示例名换成实际目录名。

    bash scripts/sync-hermes.sh my-skill group/another
    bash scripts/sync-hermes.sh --apply my-skill group/another

第一条仅预览，第二条才写入。旧版无参数全量镜像已取消，自动化调用需指定名称和 --apply。目标根或所选目录是链接时会停止。同步忽略隐藏文件，保留目标独有文件，覆盖的文件备份到 `~/.local/share/skill-backups/`。独立副本有本地修改时先比对。新目录预览只显示复制范围。

用 `bash tests/sync-hermes.sh` 在临时目录运行测试。

## 🙏 致谢

- [宝玉 (dotey)](https://x.com/dotey) — 软链接式 Skills 管理思路的提出者
- [Agent Skills 标准](https://agentskills.io/specification) — 让跨 Agent Skills 成为可能

---

<p align="center">
  <sub>Made with ❤️ for the multi-agent era</sub>
</p>
