#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_SCRIPT="$SCRIPT_DIR/download_bilibili_transcript.sh"

if [ ! -f "$TARGET_SCRIPT" ]; then
  echo "missing target script: $TARGET_SCRIPT" >&2
  exit 1
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

assert_contains() {
  local haystack="$1"
  local needle="$2"
  if [[ "$haystack" != *"$needle"* ]]; then
    echo "assertion failed: expected output to contain [$needle]" >&2
    echo "--- output ---" >&2
    printf '%s\n' "$haystack" >&2
    exit 1
  fi
}

run_with_stub() {
  local mode="$1"
  local output_dir="$2"
  local bin_dir="$TMPDIR/bin-$mode"
  mkdir -p "$bin_dir"

  cat > "$bin_dir/yt-dlp" <<'EOF'
#!/bin/bash
set -euo pipefail
MODE="${TEST_MODE:-}"

if [[ "$1" == "--version" ]]; then
  echo "test-yt-dlp"
  exit 0
fi

if [[ "$1" == "--list-subs" ]]; then
  if [[ "$MODE" == "subs" ]]; then
    echo "Language Name"
    echo "zh-Hans Chinese"
  else
    echo "no subtitles"
  fi
  exit 0
fi

OUT_TEMPLATE=""
ARGS=("$@")
for ((i=0; i<${#ARGS[@]}; i++)); do
  if [[ "${ARGS[$i]}" == "-o" ]]; then
    OUT_TEMPLATE="${ARGS[$((i+1))]}"
  fi
done

if [[ -z "$OUT_TEMPLATE" ]]; then
  echo "missing output template" >&2
  exit 2
fi

if [[ "$MODE" == "subs" && " $* " == *" --write-subs "* ]]; then
  printf '1\n00:00:00,000 --> 00:00:01,000\n你好\n' > "${OUT_TEMPLATE//%(title)s/test-video}.zh-Hans.srt"
  exit 0
fi

if [[ "$MODE" == "audio" && " $* " == *" -x "* ]]; then
  AUDIO_PATH="${OUT_TEMPLATE//%(title)s/test-video}"
  AUDIO_PATH="${AUDIO_PATH//%(ext)s/mp3}"
  : > "$AUDIO_PATH"
  exit 0
fi

exit 1
EOF
  chmod +x "$bin_dir/yt-dlp"

  TEST_MODE="$mode" PATH="$bin_dir:$PATH" bash "$TARGET_SCRIPT" "https://www.bilibili.com/video/BV-test" "$output_dir"
}

subs_output="$(run_with_stub subs "$TMPDIR/subs")"
assert_contains "$subs_output" "字幕下载成功"
assert_contains "$subs_output" "srt_to_transcript.py"
test -f "$TMPDIR/subs/test-video.zh-Hans.srt"

audio_output="$(run_with_stub audio "$TMPDIR/audio")"
assert_contains "$audio_output" "未找到可用字幕"
assert_contains "$audio_output" "音频下载成功"
assert_contains "$audio_output" "whisper"
test -f "$TMPDIR/audio/test-video.mp3"

echo "ok"
