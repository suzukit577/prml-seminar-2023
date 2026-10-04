#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
local_tex_bin="$repo_root/.tooling/2026basic/bin/universal-darwin"

export LC_ALL=C
export LANG=C
export LC_CTYPE=C

if [[ -x "$local_tex_bin/uplatex" && -x "$local_tex_bin/latexmk" ]]; then
    printf 'project-local TeX Live: %s\n' "$local_tex_bin"
    "$local_tex_bin/uplatex" --version | sed -n '1p'
    "$local_tex_bin/latexmk" -version | sed -n '1p'
    exit 0
fi

for command_name in uplatex latexmk dvipdfmx; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        printf 'missing command: %s\n' "$command_name" >&2
        printf 'The project-local TeX Live directory is also missing: %s\n' "$local_tex_bin" >&2
        exit 1
    fi
done

printf 'system TeX Live: %s\n' "$(command -v uplatex)"
uplatex --version | sed -n '1p'
latexmk -version | sed -n '1p'
