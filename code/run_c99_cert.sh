#!/usr/bin/env bash
set -euo pipefail

# Build and run the zero-libm C99 exact Sturm certifier across -O0, -O2, and UBSan+ASan,
# verifying -ffp-contract=off -mno-fma, FMA=0 via objdump, byte-identical -O0 == -O2 SHA-256,
# and paired sabotage controls.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PAPER_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC="$SCRIPT_DIR/certify_antipodal_hn.c"
BUILD_DIR="$PAPER_DIR/results/.c99_build"
OUT_LOG="$PAPER_DIR/results/c99_cert.txt"
CODE_LOG="$SCRIPT_DIR/c99_cert.txt"

mkdir -p "$BUILD_DIR" "$PAPER_DIR/results"

CC="${CC:-gcc}"
CFLAGS_COMMON="-std=c99 -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin"

$CC $CFLAGS_COMMON -O0 "$SRC" -o "$BUILD_DIR/cert_O0"
$CC $CFLAGS_COMMON -O2 "$SRC" -o "$BUILD_DIR/cert_O2"
$CC $CFLAGS_COMMON -O1 -g -fsanitize=undefined,address -fno-sanitize-recover=all "$SRC" -o "$BUILD_DIR/cert_ubsan"

objdump -d "$BUILD_DIR/cert_O0" > "$BUILD_DIR/disasm_O0.txt"
objdump -d "$BUILD_DIR/cert_O2" > "$BUILD_DIR/disasm_O2.txt"
fma_O0=$(grep -cE '\bv?fn?m(add|sub)' "$BUILD_DIR/disasm_O0.txt" || true)
fma_O2=$(grep -cE '\bv?fn?m(add|sub)' "$BUILD_DIR/disasm_O2.txt" || true)

"$BUILD_DIR/cert_O0" --sabotage > "$BUILD_DIR/out_O0.txt"
"$BUILD_DIR/cert_O2" --sabotage > "$BUILD_DIR/out_O2.txt"
"$BUILD_DIR/cert_ubsan" --sabotage > "$BUILD_DIR/out_ubsan.txt"

sha_O0=$(sha256sum "$BUILD_DIR/out_O0.txt" | awk '{print $1}')
sha_O2=$(sha256sum "$BUILD_DIR/out_O2.txt" | awk '{print $1}')
sha_ub=$(sha256sum "$BUILD_DIR/out_ubsan.txt" | awk '{print $1}')

if [ "$fma_O0" -ne 0 ] || [ "$fma_O2" -ne 0 ]; then
  echo "ERROR: FMA instructions detected (O0=$fma_O0, O2=$fma_O2)" >&2
  exit 1
fi
if [ "$sha_O0" != "$sha_O2" ] || [ "$sha_O0" != "$sha_ub" ]; then
  echo "ERROR: output mismatch across optimization/sanitizer builds ($sha_O0 vs $sha_O2 vs $sha_ub)" >&2
  exit 1
fi

{
  cat "$BUILD_DIR/out_O2.txt"
  echo ""
  echo "Compiler: $($CC --version | head -n1)"
  echo "Flags: $CFLAGS_COMMON"
  echo "FMA=0 (objdump O0=$fma_O0, O2=$fma_O2)"
  echo "-O0 == -O2 == UBSan+ASan (sha256=$sha_O2)"
} | tee "$OUT_LOG" > "$CODE_LOG"

rm -rf "$BUILD_DIR"
