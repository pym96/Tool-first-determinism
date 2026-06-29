#!/usr/bin/env sh
set -eu

SKILL_NAME="tool-first-determinism"
RAW_BASE_URL="${RAW_BASE_URL:-https://raw.githubusercontent.com/pym96/Tool-first-determinism/main}"

usage() {
  cat <<'EOF'
Install Tool-First Determinism as an agent skill.

Usage:
  ./install.sh [--dest DIR] [--force]

Options:
  --dest DIR   Skills directory to install into.
               Default: $CODEX_HOME/skills, or ~/.codex/skills when CODEX_HOME is unset.
  --force      Overwrite an existing installed copy.
  -h, --help   Show this help.

Examples:
  ./install.sh
  ./install.sh --dest ~/.agents/skills
  curl -fsSL https://raw.githubusercontent.com/pym96/Tool-first-determinism/main/install.sh | sh
EOF
}

DEST_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"
FORCE=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dest)
      if [ "$#" -lt 2 ]; then
        echo "error: --dest requires a directory" >&2
        exit 2
      fi
      DEST_ROOT=$2
      shift 2
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$DEST_ROOT" in
  "~"/*)
    DEST_ROOT="$HOME/${DEST_ROOT#~/}"
    ;;
esac

DEST_DIR="$DEST_ROOT/$SKILL_NAME"
DEST_FILE="$DEST_DIR/SKILL.md"

if [ -e "$DEST_DIR" ] && [ "$FORCE" -ne 1 ]; then
  echo "error: $DEST_DIR already exists. Re-run with --force to overwrite." >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

SCRIPT_DIR=$(CDPATH= cd "$(dirname "$0")" 2>/dev/null && pwd || printf '.')
LOCAL_SKILL="$SCRIPT_DIR/SKILL.md"

if [ -f "$LOCAL_SKILL" ]; then
  cp "$LOCAL_SKILL" "$DEST_FILE"
else
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$RAW_BASE_URL/SKILL.md" -o "$DEST_FILE"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$DEST_FILE" "$RAW_BASE_URL/SKILL.md"
  else
    echo "error: curl or wget is required when installing from a remote script." >&2
    exit 1
  fi
fi

echo "Installed $SKILL_NAME to $DEST_FILE"
echo "Restart your agent so it can discover the new skill."
