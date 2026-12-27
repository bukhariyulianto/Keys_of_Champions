# Jejak Cahaya: Museum Para Sahabat Nabi

**Keys of Champions** · [Buka halaman web](https://bukhariyulianto.github.io/Keys_of_Champions/) · [English](#english)

Blueprint game edukasi Roblox tentang sejarah peradaban Islam pada masa Nabi Muhammad SAW dan para sahabat, untuk Gen Z dan Gen Alpha.

**Status:** draf rancangan. Halaman web interaktif sudah ada. Game Roblox dan script Luau belum dibuat.

Halaman web: https://bukhariyulianto.github.io/Keys_of_Champions/

## Konsep

Pemain menjadi pencari ilmu di museum. Mulai dari Gerbang Hijrah, mencari clue di Perpustakaan Peradaban Islam, masuk ke gerbang peristiwa, memecahkan teka-teki, lalu mengumpulkan Kunci Ilmu.

Potensi yang dilatih: mata (mengamati), telinga (menyimak), ingatan (menyusun urutan), ilmu (mencari clue), dan akal (membedakan benar dan salah).

## Denah Museum (22 Gerbang)

| Area | Gerbang |
|---|---|
| Lobi | Hijrah, Pasar Madinah, Komunikasi |
| Ruang Prolog | Awal Iman, Keteguhan Bilal, Habasyah, Mush'ab |
| Gerbang khusus | Isra Mi'raj |
| Sayap Madinah | Badr, Uhud, Khandaq, Hudaibiyah, Khaibar, Mu'tah, Fathu Makkah, Hunain, Tabuk, Haji Wada' |
| Sayap Khulafaur Rasyidin | Abu Bakar, Yamamah, Yarmuk, Mushaf Utsman |

Cakupannya momen utama, belum semua peristiwa.

## Isi Halaman Web

Tampilan seperti slide, dengan dua kelompok menu (Interaksi, serta Info & Sumber). Isi yang panjang dibagi per "Bagian" agar muat di satu layar.

| Menu | Isi |
|---|---|
| Denah | Peta museum yang bisa digeser dan diperbesar, pilihan sayap, daftar gerbang |
| Teka-teki, misi | Teka-teki per gerbang; misi mencari 3 cahaya untuk mendapat artefak |
| Brankas | Artefak dan lencana per nama pemain, disimpan di browser perangkat |
| Arena latihan | Susun urutan, nilai adab dan keselamatan, uji ketangkasan |
| Peta, Cerita, Soal | Timeline beranimasi (Perjuangan, Ekonomi & Muamalah, Komunikasi) dan soal benar/salah |
| Qirad | Aturan muamalah dan simulasi bagi hasil |
| Latihan | Dalil memanah, berkuda, renang, lari, gulat, tombak; simulasi 6 olahraga |
| Ilmu | Alur belajar dan penerjemahan, 8 tokoh, teka-teki dan visual aljabar Al-Khawarizmi |
| Sholat | Perkiraan waktu sholat per kota atau lokasi, alarm dengan file adzan pilihan sendiri |
| Suara, Rancangan, Ikon, Sumber | Contoh efek suara, rancangan game, paket ikon, label sumber |

Tombol 🔊 mematikan efek suara. Alarm sholat hanya berbunyi selama halaman terbuka.

## Berkas dan Cara Memasang (GitHub Pages)

```
index.html
favicon.ico, favicon.svg, apple-touch-icon.png, site.webmanifest
assets/  (icon-192, icon-512, og-image, github-social-preview)
README.md
```

1. Unggah semua berkas ke akar repo `Keys_of_Champions`, pertahankan folder `assets`.
2. Buka Settings, lalu Pages, pilih branch `main` dan folder `/ (root)`.
3. Alamat: https://bukhariyulianto.github.io/Keys_of_Champions/

## Event Spesial dan Soundtrack

| Event | Tanggal 2027 | Efek visual |
|---|---|---|
| Isra Mi'raj 1448 H | 5 Januari | Bintang, partikel cahaya, garis cahaya malam |
| Awal Ramadan 1448 H | 8 Februari (perkiraan) | Lentera dan bulan sabit |
| Nuzulul Qur'an | 24 Februari (perkiraan) | Sinar cahaya |
| Idul Fitri 1448 H | 10 Maret (menunggu penetapan) | Ketupat, sabit, kembang api |
| Idul Adha 1448 H | 17 Mei (menunggu penetapan) | Langit senja dan tenda |
| Tahun Baru 1449 H | 6 Juni | Butiran pasir |
| Maulid Nabi 1449 H | 15 Agustus | Daun dan cahaya lembut |
| Isra Mi'raj 1449 H | 26 Desember | Sama dengan Isra Mi'raj |

- Event terdekat bisa dimainkan: kumpulkan 5 cahaya, jawab soal, dapat lencana. Event lain menampilkan pratinjau efek.
- Daftar berganti otomatis mengikuti tanggal perangkat. Jadwal 2028 belum diisi.
- Soundtrack disintesis di browser (tanpa berkas audio), berbeda untuk museum, kelompok gerbang, dan tiap event. Mulai setelah ketukan pertama.
- Tombol 🎵 mematikan musik; tombol 🔊 mematikan semua suara. Musik berhenti saat adzan berbunyi.
- Tanpa lantunan ayat dan tanpa penggambaran tokoh.

## Gameplay

- Sesi 5–8 menit per gerbang.
- Co-op 2–4 pemain, tiap pemain memegang clue berbeda.
- Salah jawab: tampilkan sumber dan coba kasus lain, tanpa hukuman berat.

## Quest dan Perdagangan

- Quest diambil lewat dialog dengan NPC warga anonim. Hadiahnya koin game dan EXP.
- Barang dagang: kain atau baju, makanan, rempah, karpet, perhiasan, hewan.
- Stand dan banner bisa dikustom.
- Transportasi (keledai, kuda, unta) diraih lewat quest, bukan gacha.
- Lelang terbuka tanpa penawar palsu. Tidak ada riba atau undian.
- Latihan memanah hanya ke papan sasaran. Peristiwa perang dimainkan sebagai teka-teki strategi.
- Item mingguan, cerita tambahan tahunan, dan hiasan terbatas saat Idul Fitri dan Idul Adha.

## Adab dan Batasan Desain

- Tanpa patung. Nabi SAW dan para sahabat tidak digambarkan, tidak disuarakan, dan tidak dimainkan.
- Mi'raj tidak divisualkan, hanya cahaya dan teks.
- Tanpa dialog karangan, adegan penyiksaan, atau pembunuhan.
- Ayat Al-Qur'an tidak dijadikan latar musik atau efek suara.
- Tidak membahas perdebatan antaraliran.

## Teknis Roblox

- Lobi satu Place. Area peristiwa memakai StreamingEnabled atau Place terpisah.
- Ukuran peta awal sekitar 1000 studs, lalu diuji di HP.
- Kunci, koin, EXP, dan jawaban dihitung di server. Simpan data dengan session lock.
- Kontrol: thumbstick dan ketuk di HP/tablet; WASD, E, dan klik di PC.
- Cek ulang Community Standards Roblox, rating konten, PP Tunas, dan IGRS sebelum rilis.

## Tahapan

1. Lobi, perpustakaan, gerbang Badr, dan pasar kecil.
2. Uhud, Khandaq, dan Isra Mi'raj.
3. Gerbang lainnya.

## Catatan Sumber

- Mengajarkan renang: An-Nasa'i, Sunan Al-Kubra, disahihkan Al-Albani.
- Gulat Rukanah (Abu Dawud 4078, Tirmidzi 1784): derajatnya diperselisihkan.
- Gulat Samurah dan Rafi': riwayat kitab sirah, bukan hadis sahih.
- Penerjemahan besar-besaran terjadi pada era Abbasiyah, bukan masa sahabat, dan tidak mencakup semua ilmu dari semua bahasa.
- Halaman menyatakan Muslim 102 dan 1605 sudah dicocokkan dengan sunnah.com.

## Belum Diverifikasi

- [ ] Bukhari 604, 2731, 3642, 3667, 4261, 4289, dan 4418
- [ ] Bukhari 454, 2849, 6114; Muslim 1919, 2664, 2699; Abu Dawud 2578
- [ ] Soal event: Bukhari 953, 1503, 1923, 2004, 3934; Muslim 1162
- [ ] Nomor hadis lain, termasuk materi brankas dan arena
- [ ] Riwayat tawanan Badar mengajar baca-tulis (Musnad Ahmad)
- [ ] Rincian tokoh ilmuwan selain Al-Khawarizmi
- [ ] Halaman dan jilid Sirah Ibnu Hisyam serta Tarikh Ath-Thabari
- [ ] Sumber sejarah merpati pos dan kaidah kerugian qirad
- [ ] Jadwal sholat dibandingkan dengan jadwal resmi Kemenag
- [ ] Teka-teki, tanggal, dan lokasi peta oleh ustaz atau ahli sirah

Materi muamalah bersifat edukasi sejarah, bukan fatwa.

## English

**Keys of Champions** is a design blueprint for an educational Roblox game about Islamic civilisation in the time of Prophet Muhammad ﷺ and his companions, made for Gen Z and Gen Alpha.

**Status:** draft. An interactive web page is available (mostly in Indonesian). The Roblox game and Luau scripts have not been built yet.

- Players explore a museum, find clues in a library, solve puzzles and collect Keys of Knowledge.
- 22 gates are planned; phase 1 covers the lobby, library, Badr gate and a small market.
- Designed for 2–4 player co-op, 5–8 minutes per gate.
- No statues; the Prophet ﷺ and the companions are never depicted, voiced or played.
- Historical content has not yet been verified by a scholar.
