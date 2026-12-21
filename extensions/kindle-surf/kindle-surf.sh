#!/bin/sh

set -u

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CONFIG_FILE="$SCRIPT_DIR/../../config.env"
DEFAULT_HOME="https://m.youtube.com/"
DEFAULT_LOG="/mnt/us/kindle-surf.log"

if [ -r "$CONFIG_FILE" ]; then
  # shellcheck disable=SC1090
  . "$CONFIG_FILE"
fi

HOME_URL=${KINDLE_SURF_HOME:-$DEFAULT_HOME}
LOG_FILE=${KINDLE_SURF_LOG:-$DEFAULT_LOG}

log() {
  message="$(date '+%Y-%m-%d %H:%M:%S') kindle-surf: $*"
  printf '%s\n' "$message" >> "$LOG_FILE" 2>/dev/null || true
}

open_url() {
  url="$1"
  if command -v lipc-set-prop >/dev/null 2>&1; then
    if lipc-set-prop com.lab126.browser url "$url" >> "$LOG_FILE" 2>&1; then
      log "opened $url"
      exit 0
    fi
  fi
  log "unable to open $url: lipc-set-prop is missing or rejected the request"
  exit 1
}

case "${1:-home}" in
  home) open_url "$HOME_URL" ;;
  search) open_url "https://m.youtube.com/results?search_query=Kindle+Surf" ;;
  wikipedia) open_url "https://en.m.wikipedia.org/" ;;
  url) [ -n "${2:-}" ] && open_url "$2" ;;
  *) log "unknown action: $1"; exit 2 ;;
esac

