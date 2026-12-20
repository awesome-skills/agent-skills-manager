---
name: agent-skills-manager
description: Install, update, remove or audit local agent skills. Check shared sources, individual symlinks and independent copies across Codex, Claude Code, Pi, OpenCode and Hermes. 统一管理、安装、精简或同步 Skill，检查分布和修复软链接。
---

# Agent Skills Manager

## Inspect the affected paths

Start with the requested skills and clients. Check ~/.agents_skills and the actual client roots such as ~/.agents/skills, ~/.codex/skills, ~/.claude/skills, ~/.pi/agent/skills, ~/.opencode/skills and ~/.hermes/skills. A missing root does not imply a broken installation.

- Inspect the root AND the selected entry with ls -ld and readlink. Follow nested groups. Check for dangling links before treating an entry as absent.
- Compare resolved files (test file1 -ef file2), then diff independent copies including scripts, references and assets. Count actual SKILL.md files, excluding hidden backups and metadata. Report shared files once.
- Check Git ownership, local changes and client-specific exclusions. A shared entry may itself link to a checkout. Never assume every client uses the same layout or wants every skill.

## Change only the selected skills

- Install or update from the intended source. Check SKILL.md name and description. Preserve local edits and private configuration. Back up independent copies outside discovery roots before replacing them.
- Reuse shared paths. For real client roots, match the existing per-entry link or copy convention. Do not replace an entire root to fix one entry.
- For migration or repair, map conflicts and consumers first. Keep distinct variants separate. For removal, unlink only selected links and move selected real copies to a recoverable backup. Check other consumers before removing a shared source. Respect sync exclusions so removed skills stay removed.
- For content audits, differentiate project constraints from generic preferences. Preserve permissions, ownership, verification and user decisions. Evaluate proposed simplifications on representative tasks when practical.

## Hermes copies

Inspect links first. Linked entries already see their source. For independent copies from ~/.agents_skills, run from this skill directory:

    bash scripts/sync-hermes.sh example-name
    bash scripts/sync-hermes.sh --apply example-name

Preview the exact selection first. Apply copies non-hidden files and backs up overwritten files. It leaves target-only files alone. Review obsolete files separately. For skills with symlinked assets, inspect that the links will resolve at the destination.

## Verify

Check each requested client path, compare the updated files, and check for dangling links. Distinguish disk changes, client discovery after reload, and Git publication. Report skipped variants or conflicts.
