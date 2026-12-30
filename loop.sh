#!/bin/sh
set -eu
cd "$(dirname "$0")"

if [ $# -lt 2 ]; then
    echo "usage: ./loop.sh NUMBER OUT.mp4" >&2
    exit 1
fi

ffmpeg=${FFMPEG:-$(command -v ffmpeg || true)}
[ -n "$ffmpeg" ] || { echo "loop.sh needs ffmpeg: install it, or set FFMPEG to its path" >&2; exit 1; }

./draw.sh "$1" .tools/first.png 0.5
.tools/draw "film-$1" 1.8 | "$ffmpeg" -y -v error -f rawvideo -pix_fmt rgb24 -s 1080x1440 -r 15 -i - \
    -vf "fps=30,scale=out_color_matrix=bt709:out_range=tv,format=yuv420p" \
    -c:v libx264 -profile:v high -preset slow -crf 16 \
    -colorspace bt709 -color_primaries bt709 -color_trc bt709 -color_range tv -movflags +faststart "$2"
