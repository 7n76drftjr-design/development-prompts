#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_SOURCE="$ROOT_DIR/.github/agents"
INSTRUCTION_SOURCE="$ROOT_DIR/.github/instructions/hogwarts.instructions.md"
AGENT_TARGET="$HOME/.copilot/agents"
INSTRUCTION_TARGET="$HOME/.copilot/instructions"

agents=(dumbledore hermione harry snape mcgonagall)

if [[ ! -d "$AGENT_SOURCE" || ! -f "$INSTRUCTION_SOURCE" ]]; then
  echo "Error: Run this script from the cloned development-prompts repository." >&2
  exit 1
fi

mkdir -p "$AGENT_TARGET" "$INSTRUCTION_TARGET"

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
echo
echo "Hogwarts Development Council installed for this user."
echo "Reload VS Code and check the Copilot Chat agent picker."
