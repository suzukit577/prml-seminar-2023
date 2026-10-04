#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
local_tex_root="$repo_root/.tooling/2026basic"
local_tex_bin="$local_tex_root/bin/universal-darwin"

export LC_ALL=C
export LANG=C
export LC_CTYPE=C

if [[ -x "$local_tex_bin/uplatex" && -x "$local_tex_bin/latexmk" ]]; then
    export PATH="$local_tex_bin:/usr/bin:/bin:/usr/sbin:/sbin"
    export TEXMFCONFIG="$repo_root/.tooling/texmf-config"
    export TEXMFHOME="$repo_root/.tooling/texmf-home"
    export TEXMFVAR="$repo_root/.tooling/texmf-var"
else
    for command_name in uplatex latexmk dvipdfmx; do
        if ! command -v "$command_name" >/dev/null 2>&1; then
            printf 'TeX command not found: %s\n' "$command_name" >&2
            printf 'Run make check-env to inspect the configured toolchain.\n' >&2
            exit 1
        fi
    done
fi

mkdir -p "$repo_root/build" "$repo_root/pdf"

cd "$repo_root"
latexmk -outdir=build tex/linear-regression.tex
latexmk -outdir=build tex/decision-theory.tex

install -m 0644 build/linear-regression.pdf pdf/linear-regression.pdf
install -m 0644 build/decision-theory.pdf pdf/decision-theory.pdf

printf 'built: %s\n' "$repo_root/pdf/linear-regression.pdf"
printf 'built: %s\n' "$repo_root/pdf/decision-theory.pdf"
