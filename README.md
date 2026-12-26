# Cari Ide Bisnis Lokasi

Skill agent dan kumpulan script umum untuk mencari ide bisnis modal kecil–menengah di Indonesia berdasarkan **budget, tempat, dan titik lokasi maps**. Siapa saja bisa menginstall dan memakainya dengan agent mereka sendiri, atau menjalankan script-nya langsung dari terminal.

Skill ini membaca titik dari link Google Maps pengguna, melengkapi detail jalan dan POI dari OpenStreetMap, memetakan jangkar keramaian dan pesaing dalam radius, membaca perilaku konsumen dengan label tingkat bukti, memverifikasi data dari dua jalur, lalu menyaring katalog ide yang muat budget dan memberi skor transparan /30 dengan penalti ketidakpastian, hitungan impas, peta, dan uji kecil 7 hari.

> Riset dan rencana saja. Sewa tempat, beli stok/peralatan, daftar platform, menghubungi pemilik tempat, atau pengeluaran apa pun hanya sesudah pemilik usaha menyetujui tindakan dan nominal persisnya. Angka katalog adalah estimasi berlabel, bukan janji pendapatan.

## Fitur

- Resolver link pendek Google Maps menjadi nama tempat, alamat, dan koordinat dari URL akhir.
- Data utama dari Google Maps/tool tempat pengguna; OpenStreetMap sebagai pelengkap detail jalan, kelas jalan, landuse, persimpangan, dan POI terpetakan lewat geopy + Nominatim + Overpass, ber-cache dan ber-atribusi.
- Fallback input JSON manual selalu ada, jadi script tetap berguna tanpa tool tempat khusus.
- Katalog 20 ide bisnis Indonesia dengan rentang modal, margin estimasi berlabel, jangkar cocok, risiko, dan uji termurah.
- Skor /30 enam kriteria, keyakinan tinggi/sedang/rendah, penalti data hilang, gerbang “belum cukup bukti”.
- Perilaku konsumen: segmen dari jangkar nyata, jam puncak, sensitivitas harga, tema ulasan Bahasa Indonesia dengan PySastrawi.
- Geospasial: DBSCAN pesaing, kepadatan cincin 250/500/1000 m, catchment shapely/geopandas, grid H3, Turf di JavaScript.
- Laporan markdown, tabel tautan Google Maps, peta Leaflet + tile OpenStreetMap, grafik, dan workbook Excel.
- Katalog tepat 13 peran subagent riset yang diantrekan maksimal 3 berjalan bersamaan.

## Install sebagai skill agent

```bash
git clone https://github.com/aksanlanaoi-oss/cari-ide-bisnis-lokasi.git
# Salin folder hasil clone ke direktori skills agent Anda, misalnya:
cp -r cari-ide-bisnis-lokasi ~/.claude/skills/
# atau direktori skills lain yang dipakai agent Anda.
cd cari-ide-bisnis-lokasi
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
npm install
```

Lalu minta agent Anda memakai skill ini, misalnya: “budget 5 juta, titik maps ini, gerobak, waktu 6 jam sehari, usaha apa yang cocok?”

## Install dan jalan langsung dari terminal

```bash
git clone https://github.com/aksanlanaoi-oss/cari-ide-bisnis-lokasi.git
cd cari-ide-bisnis-lokasi
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
npm install

# Contoh generik berlabel contoh, bukan lokasi nyata:
node scripts/validasi_input.js references/contoh-titik.json
.venv/bin/python scripts/saring_ide.py references/contoh-titik.json
bash scripts/jalankan.sh references/contoh-titik.json hasil-contoh
.venv/bin/python scripts/buat_peta_osm.py references/contoh-titik.json hasil-contoh/peta.html
```

Script inti banyak yang cukup Python/Node stdlib dan punya fallback jelas bila dependensi opsional belum terinstall. Dependensi lengkap di `requirements.txt` dan `package.json` untuk analisis geospasial, grafik, workbook, stemming ulasan, dan peta lokal.

## Input Anda sendiri

Salin `references/template-input.json`, isi budget dan titik Anda, lalu isi jangkar/pesaing dari Google Maps/tool tempat Anda atau survei manual. Jangan mengarang nama, koordinat, rating, atau jam buka. Contoh format ada di `examples/contoh-input.json`.

```bash
cp references/template-input.json input-saya.json
# edit input-saya.json
bash scripts/jalankan.sh input-saya.json hasil-saya
.venv/bin/python scripts/klaster_pesaing.py input-saya.json
.venv/bin/python scripts/perilaku_konsumen.py input-saya.json
```

Detail OpenStreetMap untuk satu titik:

```bash
.venv/bin/python scripts/osm_detail.py -6.200000 106.816666 --radius-m 1000 --json
```

Gunakan koordinat titik Anda sendiri. Pemakaian Nominatim/Overpass/tile OSM harus wajar: satu query terpadu per titik+radius, hasil di-cache, tidak bulk download, atribusi ditampilkan.

## Struktur

- `SKILL.md` — instruksi skill untuk agent.
- `scripts/` — script Python, JavaScript, dan shell.
- `references/` — katalog ide, katalog 13 subagent, rubrik skor, template input, contoh generik, dependensi, komponen GitHub.
- `examples/` — contoh input generik.
- `requirements.txt`, `package.json` — dependensi Python dan JavaScript.

## Atribusi dan lisensi

Kode orisinal skill ini berlisensi MIT, lihat `LICENSE`.

Data peta © OpenStreetMap contributors, tersedia di bawah Open Database License. Leaflet berlisensi BSD-2-Clause. PySastrawi dan geopy berlisensi MIT. Dependensi lain dan lisensinya dicatat di `references/dependensi.md` dan `references/komponen-github.md`. Google Maps adalah layanan Google; pengguna bertanggung jawab mematuhi ketentuan layanan sumber data yang mereka pakai. Skill ini tidak melakukan scraping yang melanggar ketentuan layanan dan tidak membutuhkan API key berbayar.

## English summary

An installable agent skill and general-purpose scripts for finding small-business ideas in Indonesia from a budget, a place type, and a map point. It resolves Google Maps links, complements them with OpenStreetMap road/POI detail, maps anchors and competitors, reads consumer behavior with evidence labels, cross-checks sources, scores ideas /30 with uncertainty penalties, and produces a report, map, charts, and a 7-day test plan. Clone the repo, copy it into your agent skills directory, install `requirements.txt` into a venv and `package.json` with npm, then run the example input or your own JSON input. Research only; spending requires the business owner's explicit approval.
