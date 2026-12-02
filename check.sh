#!/usr/bin/env bash
# Builds and runs the course examples and prints what happened.
# Some files are meant to fail (see README); this script reports, it does not judge.
cd "$(dirname "$0")/code" || exit 1
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

echo "== Lean, core"
for f in lean-core/*.lean; do
  if lean "+$(cat lean-mathlib/lean-toolchain)" "$f" >"$tmp/out" 2>&1; then echo "  accepted  $f"
  else echo "  rejected  $f"; fi
done

echo "== Python"
for f in python/*.py; do python3 "$f" >/dev/null 2>&1 && echo "  ran       $f" || echo "  failed    $f"; done

echo "== Java"
for d in java/*/; do javac -d "$tmp/java" "$d"*.java >/dev/null 2>&1 && echo "  compiled  $d" || echo "  failed    $d"; done

echo "== C#"
for d in csharp/*/; do dotnet build "$d" -nologo -v q -o "$tmp/cs/$(basename "$d")" >/dev/null 2>&1 && echo "  built     $d" || echo "  failed    $d"; done
find csharp -type d \( -name obj -o -name bin \) -prune -exec rm -rf {} +

if [ "$1" = "mathlib" ]; then
  echo "== Lean, Mathlib"
  (cd lean-mathlib && lake exe cache get >/dev/null 2>&1
   for f in *.lean; do lake env lean "$f" >"$tmp/out" 2>&1 && echo "  accepted  $f" || echo "  rejected  $f"; done)
fi
