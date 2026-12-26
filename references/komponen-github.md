# Komponen GitHub yang diperiksa

Dicari dengan find-skills (`npx skills find`) dan GitHub API. Aturan:
tanpa API key berbayar/kartu, tanpa melanggar ToS Google Maps, dan
OpenStreetMap dipakai sebagai pelengkap pada versi ini.

## Kandidat diperiksa, ditolak sebagai runtime

| Repo | Lisensi | Bintang | Alasan ditolak sebagai runtime |
|---|---|---:|---|
| cablate/mcp-google-map (skill google-maps) | MIT | 518 | Wajib `GOOGLE_MAPS_API_KEY` berbayar/billing kartu |
| sandbaseai/sandbase-skills (local-market-research) | Apache-2.0 | 214 | API SandBase berbayar, ada pricing per capability |
| CartoDB/agent-skills (carto-site-selection, carto-trade-area-analysis) | MIT | 8 | Butuh akun CARTO dan LDS API berbayar untuk isochrone/enrichment |
| j-naish/business-agent-skills (google-maps-research) | tidak ada lisensi | 2 | Lisensi tidak jelas, tidak boleh disalin |
| isaaccorley/geospatial-skills | Apache-2.0 | 92 | Geospatial raster/GDAL, bukan analisis titik Google Maps |

## Ide yang dipelajari dan ditulis ulang orisinal (clean-room)

Tidak ada kode/teks kandidat yang disalin. Konsep umum yang diterapkan
dengan tulisan dan script sendiri:

- Dari google-maps (cablate): utamakan koordinat dan place_id daripada
  alamat ambigu, rantai search -> details, kegagalan tool bukan data,
  atribusi sumber. Di sini: resolver link Google Maps pemilik +
  tool tempat pengguna yang sudah ada, tanpa API key.
- Dari carto-trade-area-analysis: catchment bertingkat dan skor/ranking
  lokasi. Di sini: cincin jarak 0-250, 250-500, 500-1000 m di
  `scripts/analisis_ruas.py`, skor transparan /30 yang sudah ada.
- Dari carto-site-selection: tumpang-tindih/cannibalization pesaing.
  Di sini: pesaing se-ruas dan kepadatan per kategori/cincin.
- Dari local-market-research (sandbase): analisis kompetisi lokal,
  sentimen, pisahkan observasi dari interpretasi, sebut celah bukti.
  Di sini: `scripts/perilaku_konsumen.py` dengan label tingkat bukti
  dan `scripts/cek_akurasi.py`.

## Script/repo pendukung

Dicari untuk menambah akurasi. Data tetap
Google Maps/tool tempat; saat itu OSM dilarang, dibalik di Putaran 3.

### Diterima dan diintegrasikan

| Repo | Lisensi | Bintang | Integrasi |
|---|---|---:|---|
| har07/PySastrawi | MIT | 366 | Diinstall PySastrawi 1.2.1 ke .venv proyek; dipakai `scripts/tema_ulasan.py` untuk stemming ulasan Bahasa Indonesia. Leksikon tema keluhan/pujian ditulis orisinal. |
| devMohamedA1i/cluster-dbscan | Apache-2.0 | 0 | Konsep DBSCAN haversine dipelajari, implementasi ditulis orisinal stdlib di `scripts/klaster_pesaing.py` (tanpa menyalin kode; repo kecil belum teruji komunitas). |
| iikw-qw/delivery-geo-clustering | MIT | 0 | Konsep zona padat antar dipelajari; kepadatan cincin per km2 dan tetangga terdekat ditulis orisinal di script yang sama. |

### Diperiksa, ditolak

| Repo | Lisensi | Bintang | Alasan |
|---|---|---:|---|
| Turfjs/turf | MIT | 10598 | Mesin geospasial JS besar; kebutuhan titik kecil cukup stdlib, convex hull ditulis orisinal. |
| shapely/shapely | BSD-3-Clause | 4584 | Dependensi GEOS biner; berlebihan untuk titik/cincin/hull sederhana. |
| uber/h3-py | Apache-2.0 | 1054 | Grid H3 biner besar; catchment cincin sudah cukup untuk radius 1 km. |
| scikit-learn/scikit-learn | BSD-3-Clause | 68717 | Raksasa untuk DBSCAN titik sedikit; DBSCAN stdlib orisinal cukup dan teruji. |
| geopy/geopy | MIT | 4873 | Diterima sebagai pelengkap OpenStreetMap. |
| googlemaps/google-maps-services-python | Apache-2.0 | 4981 | Wajib API key Google Maps berbayar/billing. |
| google/open-location-code | Apache-2.0 | 4382 | Plus code hanya dicatat resolver sebagai petunjuk; decode tidak diperlukan dan tidak boleh jadi koordinat palsu. |
| fajri91/InSet | tidak ada lisensi | 163 | Leksikon sentimen Indonesia tanpa lisensi jelas; tidak disalin, leksikon tema ditulis orisinal. |
| jpawitro/twitter-sentiment-analysis-id | MIT | 7 | Notebook Twitter lama 15 MB, bukan ulasan tempat; konsep leksikon saja. |
| Parser URL Maps kecil (utkarshlcf0/atlas, unrealdinesh/gmaps-url-coords, iamutaki/google-map-extractor) | tidak ada lisensi | 0 | Tidak disalin; pola query_place_id, !1s place_id, plus code ditambah orisinal ke resolver. |
| Repo site-selection/trade-area kecil tanpa lisensi (hirorinya, Semperiem, jackson-marcus) | tidak ada lisensi | 0 | Tidak disalin; konsep catchment/saturasi sudah ada dan diperkuat script klaster. |

### Bukti uji

Komponen diuji pada data contoh generik berlabel contoh di `references/contoh-titik.json`: klaster, kepadatan cincin, tema ulasan, dan pemeriksa akurasi berjalan dari salinan publik. Data lokasi nyata pengguna tidak disertakan dalam repo ini.
