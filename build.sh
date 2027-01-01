#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
tempdir="$(mktemp -d "$PWD/build/tex.XXXXXXXX")"
cp source/main.tex "$tempdir/"
(
    cd "$tempdir"
    for pass in 1 2 3; do
        pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error -file-line-error main.tex > "run-$pass.log" || { tail -35 "run-$pass.log"; exit 1; }
        if [ "$pass" -eq 2 ]; then
            cp main.aux second.aux
            cp main.out second.out
        fi
    done
    cmp second.aux main.aux
    cmp second.out main.out
    if grep -E 'undefined (references|citations)|multiply defined|Rerun to get|Overfull \\[hv]box|destination with the same identifier' main.log; then
        echo "Please inspect $tempdir/main.log" >&2
        exit 1
    fi
)
cp "$tempdir/main.pdf" "build/Sharp-flux-thresholds-v2.pdf"
rm -rf "$tempdir"
echo "Built build/Sharp-flux-thresholds-v2.pdf"
