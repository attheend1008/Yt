#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s INPUT [OUTPUT.mp3]\n' "${0##*/}"
}

if [[ "$#" -lt 1 || "$#" -gt 2 ]]; then
  usage >&2
  exit 2
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  printf 'Error: ffmpeg is required. Install it with: pkg install ffmpeg\n' >&2
  exit 127
fi

input=$1
case "$input" in
  -*) input="./$input" ;;
esac

if [[ ! -f "$input" ]]; then
  printf 'Error: input file not found: %s\n' "$input" >&2
  exit 1
fi

if [[ "$#" -eq 2 ]]; then
  output=$2
else
  filename=${input##*/}
  stem=${filename%.*}
  if [[ "$stem" == "$filename" || -z "$stem" ]]; then
    stem=$filename
  fi
  directory=${input%/*}
  if [[ "$directory" == "$input" ]]; then
    output="$stem.mp3"
  else
    output="$directory/$stem.mp3"
  fi
fi

case "$output" in
  -*) output="./$output" ;;
esac

if [[ "$output" != *.mp3 ]]; then
  printf 'Error: output path must end in .mp3\n' >&2
  exit 2
fi

ffmpeg -hide_banner -loglevel error -n -i "$input" -vn -codec:a libmp3lame -q:a 2 "$output"
printf 'Created %s\n' "$output"
