#!/usr/bin/env bash

# Checks the R files the R converter generated with R (Rscript, base R and the codetools package R ships): the hand
# written runtime, the R sources of the dependencies (META-INF/r/src of their jars) and this project are sourced into one
# environment by the runtime's jcheck/jcheck.R, which fails on a parse error, an error at the top level, a missing
# superclass or interface, an undefined function or global (codetools: a missing class X.jnew_N or X.jclass, a missing
# runtime function), a call with the wrong number of arguments, or a sent method name that no class defines or declares.
# Only problems located in this project or the runtime count; the others are listed, since like Java the optional
# dependencies of a dependency are not transitive.
# Every class is one global name, so of the dependency files with one simple name only one is included (an org/allbinary
# one before a third party one), and a dependency class with the name of a runtime or project class is not included.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$6"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No R sources: $source_dir"
    exit 0
fi

case "$compiler" in
    "") rscript="/c/R/R-4.6.2/bin/Rscript.exe" ;;
    *) rscript="$(cygpath -u "$compiler")" ;;
esac

rm -rf "$output_dir" "$object_dir"
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$tree/jruntime"
cp -R "$source_dir/." "$output_dir/src/"
cp -R "$runtime_dir/." "$tree/jruntime/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$tree/"
fi
cp -R "$source_dir/." "$tree/"

cd "$tree" || exit 1
tab="$(printf '\t')"
( cd "$source_dir" && find . -type f -name '*.R' | sed 's|^\./||' | sort ) > "$object_dir/project-files.txt"
( cd jruntime && find . -type f -name '*.R' ! -name 'allbinary_java.R' ! -path './jcheck/*' | sed 's|^\./|jruntime/|' | sort ) > "$object_dir/runtime-files.txt"
# The files in the order they are sourced: the runtime core, the runtime classes, this project, then the dependencies
# (org/allbinary first). A file whose simple name was already included is skipped.
{
    echo "jruntime/allbinary_java.R"
    cat "$object_dir/runtime-files.txt"
    cat "$object_dir/project-files.txt"
    find . -type f -name '*.R' ! -path './jruntime/*' | sed 's|^\./||' | grep -v -x -F -f "$object_dir/project-files.txt" \
        | awk '{ print ($0 ~ /^org\/allbinary\// ? 0 : 1) "\t" $0 }' | sort -t "$tab" -k1,1 -k2,2 | cut -f2
} | awk -F/ -v skipped="$object_dir/duplicate-classes.txt" '{ if (seen[$NF]++) print > skipped; else print }' > "$object_dir/included-files.txt"

{ echo "jruntime/allbinary_java.R"; cat "$object_dir/runtime-files.txt"; cat "$object_dir/project-files.txt"; } > "$object_dir/counted-files.txt"
echo "R files: $(wc -l < "$object_dir/project-files.txt")"
if [ -s "$object_dir/duplicate-classes.txt" ]; then
    echo "R dependency classes not included (same simple name as an included class): $(tr '\n' ' ' < "$object_dir/duplicate-classes.txt")"
fi

# Rscript is a Windows program: relative paths from the tree
"$rscript" --vanilla jruntime/jcheck/jcheck.R "$(cygpath -m "$object_dir/included-files.txt")" "$(cygpath -m "$object_dir/counted-files.txt")" "${compiler_flags[@]}" > "$object_dir/rcheck.txt" 2>&1 < /dev/null
status=$?
cat "$object_dir/rcheck.txt" | head -80

if [ "$status" = "0" ] && grep -q '^R check passed' "$object_dir/rcheck.txt"; then
    echo "R compiled: $artifact"
    exit 0
fi
echo "R build failed: $artifact (Rscript status $status)" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
