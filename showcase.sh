#!/bin/sh
set -eu
cd "$(dirname "$0")"

out=${1:-showcase.mp4}
ffmpeg=${FFMPEG:-$(command -v ffmpeg || true)}
[ -n "$ffmpeg" ] || { echo "showcase.sh needs ffmpeg: install it, or set FFMPEG to its path" >&2; exit 1; }
[ -d .tools/notes ] || { echo "showcase.sh needs the piano and cello recordings in .tools/notes: see the README" >&2; exit 1; }

for n in 1 2 3 4 5 6 7 8 9; do ./draw.sh "$n" .tools/first.png 0.5; done
.tools/draw score "${out%.mp4}.wav" .tools/notes
.tools/draw reel | "$ffmpeg" -y -v error -f rawvideo -pix_fmt rgb24 -s 1080x1440 -r 30 -i - -i "${out%.mp4}.wav" \
    -vf "scale=out_color_matrix=bt709:out_range=tv:flags=accurate_rnd+full_chroma_int,format=yuv420p,setparams=range=tv:color_primaries=bt709:color_trc=bt709:colorspace=bt709" \
    -c:v libx264 -profile:v high -preset slow -crf 18 -maxrate 20M -bufsize 48M \
    -colorspace bt709 -color_primaries bt709 -color_trc bt709 -color_range tv \
    -c:a aac -b:a 320k -movflags +faststart -shortest "$out"
