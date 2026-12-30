#!/usr/bin/env bash
set -euo pipefail

SIM_DIR="/tmp/p02_sim"
PASS="SimulatedRansomKey2026!"

rm -rf "$SIM_DIR"
mkdir -p "$SIM_DIR"

for i in 1 2 3 4; do
  echo "Dummy business document $i - sensitive content placeholder" > "$SIM_DIR/document_$i.txt"
done

echo "=== 1. BASELINE FILES (PRE-ENCRYPTION) ==="
ls -la "$SIM_DIR/"

echo
echo "=== 2. BASELINE SHA256 ==="
sha256sum "$SIM_DIR"/document_*.txt | tee "$SIM_DIR/pre_hashes.txt"

echo
echo "=== 3. SIMULATED ENCRYPTION ==="
for f in "$SIM_DIR"/document_*.txt; do
  openssl enc -aes-256-cbc -pbkdf2 -salt -in "$f" -out "${f}.locked" -pass "pass:$PASS"
  rm -f "$f"
  echo "Encrypted -> ${f}.locked"
done

echo
echo "=== 4. POST-ENCRYPTION STATE ==="
ls -la "$SIM_DIR/"
sha256sum "$SIM_DIR"/document_*.txt.locked | tee "$SIM_DIR/post_hashes.txt"

echo
echo "=== 5. PB-03 DETECTION MAPPING ==="
echo "EDR-like indicator : rapid .txt -> .txt.locked replacement in $SIM_DIR"
echo "Files affected     : $(ls "$SIM_DIR"/document_*.txt.locked 2>/dev/null | wc -l)"
echo "Original .txt left : $(ls "$SIM_DIR"/document_*.txt 2>/dev/null | wc -l)"
echo "PB-03-003 / ID-RW-01  : encrypted extension + affected list captured"
echo "PB-03-003 / CON-RW-01 : simulation confined strictly to $SIM_DIR"
echo "PB-03-003 / REC-RW-01 : pre/post hash comparison used for restore validation"

echo
echo "=== 6. RESTORE VALIDATION ==="
mkdir -p "$SIM_DIR/restored"
for f in "$SIM_DIR"/document_*.txt.locked; do
  base=$(basename "$f" .locked)
  openssl enc -d -aes-256-cbc -pbkdf2 -in "$f" -out "$SIM_DIR/restored/$base" -pass "pass:$PASS"
done
sha256sum "$SIM_DIR/restored"/document_*.txt

echo
echo "=== 7. PRE vs RESTORED COMPARISON ==="
if diff <(awk '{print $1}' "$SIM_DIR/pre_hashes.txt" | sort) \
        <(sha256sum "$SIM_DIR/restored"/document_*.txt | awk '{print $1}' | sort) >/dev/null; then
  echo "RESTORE INTEGRITY: PASS"
else
  echo "RESTORE INTEGRITY: FAIL"
  exit 1
fi

echo
echo "=== 8. CLEANUP ==="
rm -rf "$SIM_DIR"
if [ ! -d "$SIM_DIR" ]; then echo "Cleanup: PASS ($SIM_DIR removed)"; else echo "Cleanup: FAIL"; fi
