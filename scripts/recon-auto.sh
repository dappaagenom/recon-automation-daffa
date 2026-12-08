#!/usr/bin/env bash

#path folder tempat tools ter instal 
export PATH="$HOME/.pdtm/go/bin:$HOME/go/bin:$PATH"

#variable lokasi file
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INPUT="$ROOT/input/domains.txt"
ALL="$ROOT/output/all-subdomains.txt"
LIVE="$ROOT/output/live.txt"
PROGRESS="$ROOT/logs/progress.log"
ERRORS="$ROOT/logs/errors.log"

#membuat folder baru kalau belum ada 
mkdir -p "$ROOT/output" "$ROOT/logs"
: > "$ALL"; : > "$LIVE"

#membaca semua domain dari file input lalu pesan error di tambahkan ke file error log
subfinder -dL "$INPUT" -silent 2>>"$ERRORS" | anew "$ALL" > /dev/null

#menampilkan semua subdomain yang aktif dan menyimpan subdomain yang hidup ke file live
httpx -l "$ALL" -silent -mc 200,301,302 -rl 50 -threads 25 -timeout 5 2>>"$ERRORS" | anew "$LIVE" > /dev/null

#ringkasan dari hasil recon
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Subdomain unik : $(wc -l < "$ALL")" | tee -a "$PROGRESS"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Live hosts     : $(wc -l < "$LIVE")" | tee -a "$PROGRESS"
