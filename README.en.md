# Agent Skills Manager

[中文](README.md)

Manage local skills for Codex, Claude Code, Pi, OpenCode and Hermes. Each client can mix a linked root, per-skill links to a shared folder or checkout, and independent copies.

## Use

Place or link this repository in a client’s skills directory. Ask `$agent-skills-manager` to inspect the paths and differences for a skill, install it for selected clients, repair a broken link or remove an installation while retaining its source checkout.

## Sync independent Hermes copies

Run from this repository with Bash and rsync. Replace the example names with paths relative to `~/.agents_skills`. The destination is `~/.hermes/skills`.

    bash scripts/sync-hermes.sh my-skill group/another
    bash scripts/sync-hermes.sh --apply my-skill group/another

Preview first. New directories show the copy scope only. Callers of the former no-argument mirror must now supply names and --apply to write. The script refuses linked destination roots or selected directories, excludes dotfiles, keeps destination-only files and backs up overwritten files under `~/.local/share/skill-backups/`. Compare local changes before applying.

Run `bash tests/sync-hermes.sh` to exercise the sync in a temporary home.

## 🙏 Credits

- [宝玉 (dotey)](https://x.com/dotey) — originated the symlink-based skills management approach
- [Agent Skills Spec](https://agentskills.io/specification) — made cross-agent skills possible

---

<p align="center">
  <sub>Made with ❤️ for the multi-agent era</sub>
</p>
