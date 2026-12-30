#!/bin/sh
set -eu
cd "$(dirname "$0")"

if [ $# -lt 2 ]; then
    echo "usage: ./draw.sh NUMBER OUT.png[,OUT.jpg] [SIZE] [LEFT TOP WIDTH HEIGHT]" >&2
    exit 1
fi

case "$1" in
    [1-5]) rays=32 ;;
    6|8) rays=40 ;;
    7) rays=96 ;;
    9) rays=64 ;;
    10) rays=56 ;;
    *) echo "there are ten pictures: 1 to 10" >&2; exit 1 ;;
esac

blood=$(command -v blood || echo "$HOME/.blood/bin/blood")
mkdir -p .tools
BLOOD_CPU=native "$blood" build doodle.main.main -o .tools/draw
[ -f ".tools/statue-$1.bin" ] || .tools/draw "take-$1" ".tools/statue-$1.bin" 3 "$rays"
.tools/draw "$@"
