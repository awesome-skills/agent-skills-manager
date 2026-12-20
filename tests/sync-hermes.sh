#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export HOME
HOME=$(mktemp -d)
trap 'rm -rf "$HOME"' EXIT
src="$HOME/.agents_skills"
dst="$HOME/.hermes/skills"
mkdir -p "$src"/{one,linked,group/two} "$dst"/{one,other}
echo new > "$src/one/SKILL.md"
echo old > "$dst/one/SKILL.md"
echo keep > "$dst/one/local"
echo keep > "$dst/other/SKILL.md"
echo skip > "$src/one/.local"
echo two > "$src/group/two/SKILL.md"
echo linked > "$src/linked/SKILL.md"
ln -s "$src/linked" "$dst/linked"
sync_skill() { bash scripts/sync-hermes.sh "$@"; }
reject() { if sync_skill "$@"; then echo "unexpected success: $*" >&2; exit 1; fi; }
reject --apply
reject --apply ../one
reject --apply one linked
reject --apply one missing
sync_skill one group/two
[[ $(cat "$dst/one/SKILL.md") == old && ! -e "$dst/group" ]]
sync_skill --apply one group/two
cmp "$src/one/SKILL.md" "$dst/one/SKILL.md"
cmp "$src/group/two/SKILL.md" "$dst/group/two/SKILL.md"
[[ $(cat "$dst/one/local") == keep && $(cat "$dst/other/SKILL.md") == keep ]]
[[ ! -e "$dst/one/.local" && -L "$dst/linked" ]]
[[ $(cat "$HOME"/.local/share/skill-backups/hermes-*/one/SKILL.md) == old ]]
echo PASS
