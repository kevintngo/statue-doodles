#!/bin/sh
set -eu
cd "$(dirname "$0")"

if [ $# -lt 2 ]; then
    echo "usage: ./draw.sh NUMBER OUT.png[,OUT.jpg] [SIZE] [LEFT TOP WIDTH HEIGHT]" >&2
    exit 1
fi

statue=$1
case "$1" in
    [1-5]) rays=32 ;;
    6|8) rays=40 ;;
    7) rays=96 ;;
    9) rays=80 ;;
    10) statue=4 rays=32 ;;
    11) statue=5 rays=32 ;;
    *) echo "there are eleven pictures: 1 to 11" >&2; exit 1 ;;
esac

blood=$(command -v blood || echo "$HOME/.blood/bin/blood")
mkdir -p .tools
BLOOD_CPU=native "$blood" build doodle.main.main -o .tools/draw
[ -f ".tools/statue-$statue.bin" ] || .tools/draw "take-$statue" ".tools/statue-$statue.bin" 3 "$rays"
.tools/draw "$@"
