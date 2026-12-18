#!/usr/bin/env bash
# 执行已下载的 release-changelog-action CLI；参数由 action.yml 以 INPUT_* 环境变量传入。
set -euo pipefail

bin="${RELEASE_CHANGELOG_BIN:-}"
if [ -z "$bin" ] || [ ! -f "$bin" ]; then
  echo "未找到 release-changelog-action 可执行文件，请先执行 scripts/action/download.sh" >&2
  exit 1
fi

exec "$bin"
