#!/usr/bin/env bash
# Link the configs in this repo into place. Anything already at a target is
# moved to ~/.local/state/dotfiles-backup/<timestamp>/ first.
#
#   ./install.sh          create or repair the links
#   ./install.sh --check  report links that are missing or were replaced by a file
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_SUPPORT="$HOME/Library/Application Support"
BACKUP="$HOME/.local/state/dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

# The skills repo, cloned next to this one.
SKILLS="$(dirname "$ROOT")/skills/skills"

# repo path, or an absolute path -> live path
LINKS=(
  "zsh/zshrc|$HOME/.zshrc"
  "zsh/zprofile|$HOME/.zprofile"
  "zsh/hushlogin|$HOME/.hushlogin"
  "starship/starship.toml|$HOME/.config/starship.toml"
  "ghostty/config|$APP_SUPPORT/com.mitchellh.ghostty/config"
  "rex/init.lua|$HOME/.config/rex/init.lua"
  "mamba/condarc|$HOME/.condarc"
  "git/gitconfig|$HOME/.gitconfig"
  "git/ignore|$HOME/.config/git/ignore"
  "git/hooks|$HOME/.config/git/hooks"
  "zed/settings.json|$HOME/.config/zed/settings.json"
  "vscode/settings.json|$APP_SUPPORT/Code/User/settings.json"
  "agents/AGENTS.md|$HOME/.pi/agent/AGENTS.md"
  "agents/AGENTS.md|$HOME/.codex/AGENTS.md"
  "agents/AGENTS.md|$HOME/.config/opencode/AGENTS.md"
  "agents/AGENTS.md|$HOME/.copilot/copilot-instructions.md"
  "$SKILLS/tldr-pr|$HOME/.agents/skills/tldr-pr"
  "$SKILLS/tldr-pr|$HOME/.claude/skills/tldr-pr"
  "$SKILLS/tldr-pr|$HOME/.config/opencode/skills/tldr-pr"
)

check=false
[[ "${1:-}" == "--check" ]] && check=true
problems=0

for entry in "${LINKS[@]}"; do
  src="${entry%%|*}"
  [[ "$src" == /* ]] || src="$ROOT/$src"
  dest="${entry#*|}"

  if [[ ! -e "$src" ]]; then
    echo "NOSRC   $src does not exist"
    problems=$((problems + 1))
    continue
  fi

  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    $check && echo "ok      $dest"
    continue
  fi

  if $check; then
    if [[ -e "$dest" ]]; then echo "DRIFT   $dest is not linked to the repo"; else echo "MISSING $dest"; fi
    problems=$((problems + 1))
    continue
  fi

  if [[ -e "$dest" || -L "$dest" ]]; then
    saved="$BACKUP/${dest#"$HOME"/}"
    mkdir -p "$(dirname "$saved")"
    mv "$dest" "$saved"
    echo "backup  $dest -> $saved"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "linked  $dest"
done

if $check; then
  [[ $problems -eq 0 ]] && echo "All links in place." || { echo "$problems problem(s). Run ./install.sh to fix."; exit 1; }
fi
