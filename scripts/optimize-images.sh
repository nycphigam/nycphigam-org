#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FORCE=false

usage() {
  cat <<'EOF'
Usage: scripts/optimize-images.sh [--force]

Creates WebP assets named <source>.optimized.webp for images used by the site.
Existing derivatives are rebuilt only when their source is newer. Use --force to
rebuild all derivatives.
EOF
}

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Required command not found: $1" >&2
    exit 1
  fi
}

is_current() {
  local source="$1"
  local output="$2"

  [ "$FORCE" = false ] && [ -f "$output" ] && [ "$output" -nt "$source" ]
}

scaled_dimensions() {
  local source="$1"
  local max_width="$2"
  local max_height="$3"
  local dimensions width height scale_width scale_height scale

  dimensions="$(identify -format '%w %h' "$source")"
  read -r width height <<< "$dimensions"

  scale_width=$((width * 100000 / max_width))
  scale_height=$((height * 100000 / max_height))
  scale=$((scale_width > scale_height ? scale_width : scale_height))

  if [ "$scale" -le 100000 ]; then
    printf '%s %s\n' "$width" "$height"
    return
  fi

  printf '%s %s\n' "$((width * 100000 / scale))" "$((height * 100000 / scale))"
}

optimize_image() {
  local source="$1"
  local max_width="$2"
  local max_height="$3"
  local output="${source%.*}.optimized.webp"
  local width height
  shift 3

  if is_current "$source" "$output"; then
    return
  fi

  read -r width height <<< "$(scaled_dimensions "$source" "$max_width" "$max_height")"
  cwebp -quiet "$@" -m 6 -resize "$width" "$height" "$source" -o "$output"
  echo "Created $output"
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --force)
      FORCE=true
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      exit 1
      ;;
  esac
  shift
done

require_command cwebp
require_command fd
require_command identify
cd "$PROJECT_ROOT"

optimize_image static/hq_assets/xi-graduate-shield.png 80 82 -lossless
optimize_image static/theme/img/hero-bg.jpg 2560 1440 -q 90
optimize_image static/photos/about_us.jpg 1200 1200 -q 90
optimize_image static/photos/leadership/dustin-fox.jpg 800 800 -q 90
optimize_image static/photos/leadership/matt-adams.jpg 800 800 -q 90
optimize_image static/photos/treasurer/i-want-you.jpg 886 1200 -q 90
optimize_image static/photos/pig-dinner-splash-square.jpeg 1600 900 -q 90

while IFS= read -r -d '' source; do
  optimize_image "$source" 1200 1200 -q 90
done < <(fd -0 -t f -e jpg -e jpeg -e png . static/photos/gallery \
  --exclude '*.optimized.*')
