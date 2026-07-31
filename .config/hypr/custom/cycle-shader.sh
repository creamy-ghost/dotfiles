#!/usr/bin/env bash
# Preprocess a HyDE shader (resolve //!source= and .inc includes) into a compiled .glsl
# usage: cycle-shader.sh <name>
set -e
name="$1"
shaders_dir="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/shaders"
frag="$shaders_dir/$name.frag"
out="$shaders_dir/.compiled-$name.glsl"

[ -f "$frag" ] || {
	echo "shader not found: $frag" >&2
	exit 1
}

files=()

src=$(grep -iE '^\s*//\s*!source\s*=\s*.*' "$frag" | head -n1 | sed -E 's/^\s*\/\/\s*!source\s*=\s*//I' | xargs)
if [ -n "$src" ]; then
	src=$(eval echo "$src")
	[ -f "$src" ] && files+=("$src")
fi

[ -f "$shaders_dir/$name.inc" ] && files+=("$shaders_dir/$name.inc")
files+=("$frag")

printf '#version 300 es\n\n' >"$out"
for f in "${files[@]}"; do
	sed '/^\s*#version\s/d' "$f" >>"$out"
	printf '\n' >>"$out"
done
