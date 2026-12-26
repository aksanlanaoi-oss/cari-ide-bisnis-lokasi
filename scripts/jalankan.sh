#!/usr/bin/env bash
# Satu perintah: input JSON -> validasi JS -> laporan + tautan Google Maps + SVG offline.
# Pakai: bash jalankan.sh input.json folder_keluaran
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
INPUT="${1:?sebutkan file input JSON}"
KELUARAN="${2:?sebutkan folder keluaran}"
NODE="${NODE:-node}"
command -v "$NODE" >/dev/null 2>&1 || { echo "Node.js tidak ditemukan di PATH" >&2; exit 1; }
# Pakai Python dari venv proyek bila tersedia.
PYTHON="${PYTHON:-python3}"
if [ -x ".venv/bin/python" ]; then PYTHON=".venv/bin/python"; fi
"$NODE" "$DIR/validasi_input.js" "$INPUT"
"$PYTHON" "$DIR/skor_lokasi.py" --rencana >/dev/null
"$PYTHON" "$DIR/analisis_ruas.py" "$INPUT" >/dev/null
"$PYTHON" "$DIR/perilaku_konsumen.py" "$INPUT" >/dev/null
"$PYTHON" "$DIR/buat_laporan.py" "$INPUT" "$KELUARAN"
"$PYTHON" "$DIR/saring_ide.py" "$INPUT" --json | "$NODE" "$DIR/format_tabel.js"
