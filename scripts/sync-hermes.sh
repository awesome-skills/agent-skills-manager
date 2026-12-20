#!/usr/bin/env bash
# Preview by default. Only update explicitly named skill directories.
set -euo pipefail
usage() { echo "Usage: bash scripts/sync-hermes.sh [--dry-run|--apply] skill [group/skill ...]"; }
apply=false
case ${1:-} in
  --apply) apply=true; shift ;;
  --dry-run) shift ;;
  -h|--help) usage; exit 0 ;;
esac
if (( $# == 0 )); then usage >&2; exit 2; fi
source_root="$HOME/.agents_skills"
target_root="$HOME/.hermes/skills"
if [[ -L "$target_root" ]]; then
  echo "Hermes root is linked. Inspect its target instead of writing through it." >&2
  exit 1
fi
# Validate the entire selection before the first write.
for skill in "$@"; do
  if [[ ! $skill =~ ^[a-zA-Z0-9_][a-zA-Z0-9_.-]*(/[a-zA-Z0-9_][a-zA-Z0-9_.-]*)*$ ]]; then
    echo "Invalid skill path: $skill" >&2; exit 2
  fi
  src="$source_root/$skill"
  dst="$target_root/$skill"
  [[ -f "$src/SKILL.md" ]] || { echo "Missing $src/SKILL.md" >&2; exit 1; }
  parent="$dst"
  while [[ "$parent" != "$target_root" ]]; do
    if [[ -L "$parent" || ( -e "$parent" && ! -d "$parent" ) ]]; then
      echo "Not a real directory: $parent. Inspect this entry manually." >&2; exit 1
    fi
    parent=$(dirname "$parent")
  done
  if [[ -d "$dst" && "$src" -ef "$dst" ]]; then
    echo "Already shared: $dst" >&2; exit 1
  fi
done
opts=(-aic --exclude='.*')
if ! $apply; then
  echo "Preview only. Re-run with --apply to copy these skills."
  opts+=(-n)
else
  backup="$HOME/.local/share/skill-backups"
  mkdir -p "$backup"
  backup=$(mktemp -d "$backup/hermes-XXXXXXXX")
  echo "Overwritten files backed up under $backup"
fi
for skill in "$@"; do
  src="$source_root/$skill"
  dst="$target_root/$skill"
  echo "$skill -> $dst"
  if $apply; then
    mkdir -p "$dst"
    rsync "${opts[@]}" --backup --backup-dir="$backup/$skill" "$src/" "$dst/"
  elif [[ -d "$dst" ]]; then
    rsync "${opts[@]}" "$src/" "$dst/"
  else
    echo "New copy of $src (excluding dotfiles)"
  fi
done
