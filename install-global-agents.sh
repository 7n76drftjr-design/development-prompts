#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_SOURCE="$ROOT_DIR/.github/agents"
INSTRUCTION_SOURCE="$ROOT_DIR/.github/instructions/hogwarts.instructions.md"
SKILL_SOURCE="$ROOT_DIR/skills"
AGENT_TARGET="$HOME/.copilot/agents"
INSTRUCTION_TARGET="$HOME/.copilot/instructions"
SKILL_TARGET="$HOME/.copilot/skills"

agents=(
  dumbledore hermione harry snape mcgonagall
  chairman socrates da-vinci einstein sun-tzu napoleon
)

if [[ ! -d "$AGENT_SOURCE" || ! -f "$INSTRUCTION_SOURCE" || ! -d "$SKILL_SOURCE" ]]; then
  echo "Error: Run this script from the cloned development-prompts repository." >&2
  exit 1
fi

mkdir -p "$AGENT_TARGET" "$INSTRUCTION_TARGET" "$SKILL_TARGET"

for name in "${agents[@]}"; do
  source_file="$AGENT_SOURCE/$name.agent.md"
  if [[ ! -f "$source_file" ]]; then
    echo "Error: Missing $source_file" >&2
    exit 1
  fi
  cp "$source_file" "$AGENT_TARGET/"
  echo "Installed: $AGENT_TARGET/$name.agent.md"
done

cp "$INSTRUCTION_SOURCE" "$INSTRUCTION_TARGET/hogwarts.instructions.md"
echo "Installed: $INSTRUCTION_TARGET/hogwarts.instructions.md"

for skill_dir in "$SKILL_SOURCE"/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  if [[ ! -f "$skill_dir/SKILL.md" ]]; then
    echo "Warning: Skipping $skill_name (SKILL.md not found)" >&2
    continue
  fi
  mkdir -p "$SKILL_TARGET/$skill_name"
  cp -R "$skill_dir/." "$SKILL_TARGET/$skill_name/"
  echo "Installed Skill: $SKILL_TARGET/$skill_name"
done

echo
echo "Hogwarts Development Council and Historical Council agents and shared Skills installed for this user."
echo "Reload VS Code and check the Copilot Chat agent picker."
