# recon-automation-daffa

Script Bash sederhana untuk mengautomasi subdomain enumeration dan pengecekan live host dari banyak domain sekaligus.

## Deskripsi
Project ini membaca daftar domain dari input/domains.txt, mencari subdomain, menghapus duplikat lalu memeriksa subdomain yang sedang live. kemudian seluruh proses dicatat ke log 

## Setup Environtment

### Install Tools
install Golang
```shell
sudo apt update && sudo apt install -y git golang-go jq
```
Tambah Path agar dapat terpanggil di scriptnya nanti
```shell
echo 'export PATH=$HOME/.pdtm/go/bin:$HOME/go/bin:$PATH' >> ~/.zshrc
source ~/.zshrc
```
Install pdtm
```shell
go install –v github.com/projectdiscovery/pdtm/cmd/pdtm@latest
```
Install subfinder dan httpx lewat pdtm
```shell
pdtm -i subfinder,httpx
```
Install anew
```shell
go install -v github.com/tomnomnom/anew@latest
```
Verifikasi tools apakah sudah terinstall
```shell
subfinder -version
httpx -version
which anew
```

## How To Use

### Clone Git 
```shell
git clone https://github.com/dappaagenom/recon-automation-daffa.git
cd recon-automation-daffa
```

### Running script
Sebelum menjalankan scriptnya, ubah dulu izin nya 
```shell
chmod +x scripts/recon-auto.sh
```
lalu bisa dijalankan
```shell
./scripts/recon-auto.sh
```

## Contoh Input dan Output

### Input
domains.txt
```
google.com
shopify.com
github.com
tesla.com
ibm.com
```

### Output
all-subdomains.txt
```
essbase-prod-esbs.cbf.corp.google.com
6sgsi7du25xlmjoo27gjaxmrapf6ubnsxmplhybzxypgfxkiijoq.mx-verification.google.com
93-cache-blicnet.google.com
corpnat-104-133-221-91.corp.google.com
mail-iu0-f105.google.com
pub-4568315214444198.afd.ghs.google.com
git.fit.google.com
exbii.is.awesome.svc-1.google.com
04rjr8q.sites.google.com
corpnat-104-132-81-91.corp.google.com
```
live.txt
```
https://000glyi.sites.google.com
https://000jsxk.sites.google.com
https://003xznk.sites.google.com
https://008ke6g.sites.google.com
http://0080khp.sites.google.com
https://00e6wrs.sites.google.com
https://00f6msy.sites.google.com
https://00k23xy.sites.google.com
https://00o.spreadsheets.google.com
https://00t5l2h.sites.google.com
```
logs/progress.log
```
[2026-12-08 19:43:08] Subdomain unik : 1018155
[2026-12-08 19:43:08] Live hosts     : 466
``` 

## Penjelasan singkat code
```bash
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
```

## Screenshot Terminal

### Eksekusi Script
<img width="926" height="1048" alt="Screenshot_2026-12-08_19_43_19" src="https://github.com/user-attachments/assets/59b1bde9-1735-428a-a062-1fdf1952dddb" />


### Hasil live.txt
<img width="926" height="1048" alt="Screenshot_2026-12-08_19_53_16" src="https://github.com/user-attachments/assets/2edc2280-f5a3-4bfb-afd8-f008e938d24d" />



