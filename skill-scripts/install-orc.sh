#!/bin/sh
# Clone (or update) iterm-orchestrator, build it in release mode, install `orc` into the
# skill-manager bin dir, and materialise ~/.orc. Set ORC_SOURCE to a local checkout or another
# git URL to build from there instead.
set -eu
: "${SKILL_MANAGER_BIN_DIR:?}" "${SKILL_MANAGER_CACHE_DIR:?}"
SRC="${ORC_SOURCE:-https://github.com/haydenrear/iterm-orchestrator.git}"
REF="${ORC_REF:-main}"
WORK="$SKILL_MANAGER_CACHE_DIR/orc-build"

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
install -m 0755 "$BUILD_DIR/target/release/orc" "$SKILL_MANAGER_BIN_DIR/orc"
"$SKILL_MANAGER_BIN_DIR/orc" init >/dev/null
echo "installed $SKILL_MANAGER_BIN_DIR/orc (from $SRC@$REF); home: ${ORC_HOME:-$HOME/.orc}"
