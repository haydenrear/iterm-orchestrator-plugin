#!/bin/sh
# Clone (or update) iterm-orchestrator, build it in release mode, install `iterm-orchestrator` into the
# skill-manager bin dir, and materialise ~/.iterm-orchestrator. Set ITERM_ORCHESTRATOR_SOURCE to a local checkout or another
# git URL to build from there instead.
set -eu
: "${SKILL_MANAGER_BIN_DIR:?}" "${SKILL_MANAGER_CACHE_DIR:?}"
SRC="${ITERM_ORCHESTRATOR_SOURCE:-https://github.com/haydenrear/iterm-orchestrator.git}"
REF="${ITERM_ORCHESTRATOR_REF:-main}"
WORK="$SKILL_MANAGER_CACHE_DIR/iterm-orchestrator-build"

command -v cargo >/dev/null 2>&1 || { echo "cargo not found; install Rust (https://rustup.rs) and rerun" >&2; exit 1; }

if [ -d "$SRC" ]; then
  BUILD_DIR="$SRC"
else
  mkdir -p "$WORK"
  if [ -d "$WORK/src/.git" ]; then
    git -C "$WORK/src" fetch -q origin "$REF" && git -C "$WORK/src" checkout -q FETCH_HEAD
  else
    git clone -q --depth 1 --branch "$REF" "$SRC" "$WORK/src"
  fi
  BUILD_DIR="$WORK/src"
fi

( cd "$BUILD_DIR" && cargo build --release --quiet )
install -m 0755 "$BUILD_DIR/target/release/iterm-orchestrator" "$SKILL_MANAGER_BIN_DIR/iterm-orchestrator"
"$SKILL_MANAGER_BIN_DIR/iterm-orchestrator" init >/dev/null
echo "installed $SKILL_MANAGER_BIN_DIR/iterm-orchestrator (from $SRC@$REF); home: ${ITERM_ORCHESTRATOR_HOME:-$HOME/.iterm-orchestrator}"
