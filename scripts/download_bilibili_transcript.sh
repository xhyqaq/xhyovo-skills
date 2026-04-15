#!/bin/bash
# 从 B 站视频抓取 transcript：
# 1. 优先下载字幕并清洗为 transcript
# 2. 没有字幕时回退为下载音频
# 3. 若本机已安装 whisper，则自动转写
#
# 用法:
#   ./download_bilibili_transcript.sh <Bilibili_URL> [输出目录]

set -euo pipefail

URL="${1:-}"
OUTPUT_DIR="${2:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLEANER="$SCRIPT_DIR/srt_to_transcript.py"
WHISPER_MODEL="${WHISPER_MODEL:-small}"
MLX_WHISPER_MODEL="${MLX_WHISPER_MODEL:-mlx-community/whisper-small-mlx-8bit}"
HF_HUB_DISABLE_XET="${HF_HUB_DISABLE_XET:-1}"
YTDLP_PROXY="${YTDLP_PROXY:-}"

if [ -n "$YTDLP_PROXY" ]; then
  YT_DLP_PROXY_ARGS=(--proxy "$YTDLP_PROXY")
else
  # 显式禁用系统代理，避免 B 站媒体流在本机代理链路上被重置。
  YT_DLP_PROXY_ARGS=(--proxy "")
fi

usage() {
  echo "用法: ./download_bilibili_transcript.sh <Bilibili_URL> [输出目录]"
}

require_cmd() {
  local cmd="$1"
  local hint="${2:-}"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "❌ 缺少依赖: $cmd" >&2
    if [ -n "$hint" ]; then
      echo "   安装提示: $hint" >&2
    fi
    exit 1
  fi
}

newest_generated_file() {
  local marker="$1"
  local dir="$2"
  find "$dir" -type f -newer "$marker" | sort | head -n 1
}

run_cleaner() {
  local subtitle_file="$1"
  if [ ! -f "$CLEANER" ]; then
    echo "⚠️ 未找到清洗脚本: $CLEANER"
    return 0
  fi
  echo ">>> 使用清洗脚本: $CLEANER"
  python3 "$CLEANER" "$subtitle_file"
}

run_whisper_if_available() {
  local audio_file="$1"
  if command -v mlx_whisper >/dev/null 2>&1; then
    echo ">>> 检测到 mlx_whisper，开始自动转写（模型: $MLX_WHISPER_MODEL, HF_HUB_DISABLE_XET=$HF_HUB_DISABLE_XET）..."
    HF_HUB_DISABLE_XET="$HF_HUB_DISABLE_XET" mlx_whisper "$audio_file" \
      --language Chinese \
      --model "$MLX_WHISPER_MODEL" \
      --output-format txt \
      --output-dir "$(dirname "$audio_file")"
    return 0
  fi

  if command -v whisper >/dev/null 2>&1; then
    echo ">>> 检测到 whisper，开始自动转写（模型: $WHISPER_MODEL）..."
    whisper "$audio_file" \
      --language Chinese \
      --model "$WHISPER_MODEL" \
      --output_format txt \
      --output_dir "$(dirname "$audio_file")"
    return 0
  fi

  if command -v faster-whisper >/dev/null 2>&1; then
    echo ">>> 检测到 faster-whisper，开始自动转写..."
    faster-whisper "$audio_file" --language zh --output_dir "$(dirname "$audio_file")"
    return 0
  fi

  echo "⚠️ 当前未安装 mlx_whisper / whisper / faster-whisper，已保留音频文件：$audio_file"
  echo "   后续可执行："
  echo "   mlx_whisper \"$audio_file\" --language Chinese --model \"$MLX_WHISPER_MODEL\" --output-format txt --output-dir \"$(dirname "$audio_file")\""
  echo "   whisper \"$audio_file\" --language Chinese --model \"$WHISPER_MODEL\" --output_format txt --output_dir \"$(dirname "$audio_file")\""
}

download_subtitle() {
  local marker="$1"
  local mode="$2"

  local common_args=(
    "${YT_DLP_PROXY_ARGS[@]}"
    --sub-format srt
    --skip-download
    -o "$OUTPUT_DIR/%(title)s"
    "$URL"
  )

  if [ "$mode" = "manual" ]; then
    yt-dlp --write-subs \
      --sub-langs "zh-Hans,zh-Hant,zh-CN,zh-TW,zh,en" \
      "${common_args[@]}" >/dev/null 2>&1 || return 1
  else
    yt-dlp --write-auto-subs \
      --sub-langs "zh-Hans,zh-Hant,zh-CN,zh-TW,zh,en" \
      "${common_args[@]}" >/dev/null 2>&1 || return 1
  fi

  local found
  found="$(find "$OUTPUT_DIR" -type f \( -name "*.srt" -o -name "*.vtt" \) -newer "$marker" | sort | head -n 1)"
  if [ -n "$found" ]; then
    echo "$found"
    return 0
  fi

  return 1
}

download_audio() {
  local marker="$1"
  yt-dlp \
    "${YT_DLP_PROXY_ARGS[@]}" \
    -x \
    --audio-format mp3 \
    -o "$OUTPUT_DIR/%(title)s.%(ext)s" \
    "$URL" >/dev/null 2>&1

  local found
  found="$(find "$OUTPUT_DIR" -type f \( -name "*.mp3" -o -name "*.m4a" -o -name "*.wav" \) -newer "$marker" | sort | head -n 1)"
  if [ -n "$found" ]; then
    echo "$found"
    return 0
  fi

  return 1
}

if [ -z "$URL" ]; then
  usage
  exit 1
fi

require_cmd "yt-dlp" "brew install yt-dlp"
mkdir -p "$OUTPUT_DIR"

MARKER="$(mktemp)"
touch "$MARKER"
trap 'rm -f "$MARKER"' EXIT

echo ">>> 检查可用字幕..."
yt-dlp "${YT_DLP_PROXY_ARGS[@]}" --list-subs --no-download "$URL" 2>/dev/null | tail -20 || true
echo

echo ">>> 尝试下载人工字幕..."
if subtitle_file="$(download_subtitle "$MARKER" "manual")"; then
  echo "✅ 字幕下载成功: $subtitle_file"
  run_cleaner "$subtitle_file"
  echo "✅ 已完成：字幕抓取 + transcript 清洗"
  exit 0
fi

echo ">>> 未找到人工字幕，尝试自动字幕..."
if subtitle_file="$(download_subtitle "$MARKER" "auto")"; then
  echo "✅ 自动字幕下载成功: $subtitle_file"
  run_cleaner "$subtitle_file"
  echo "✅ 已完成：自动字幕抓取 + transcript 清洗"
  exit 0
fi

echo ">>> 未找到可用字幕，回退为下载音频..."
audio_file="$(download_audio "$MARKER")" || {
  echo "❌ 音频下载失败"
  exit 1
}

echo "✅ 音频下载成功: $audio_file"
run_whisper_if_available "$audio_file"
