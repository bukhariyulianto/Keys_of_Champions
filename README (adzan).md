# Museum Jejak Para Sahabat

Blueprint dan prototipe web untuk game edukasi Roblox tentang sejarah para sahabat, latihan kekuatan, dan sejarah ilmu pengetahuan. Belum berisi kode Luau atau file Roblox Studio.

## Isi proyek

| File | Kegunaan |
|---|---|
| `museum-jejak-para-sahabat.html` | Prototipe interaktif: slide, peta, teka-teki, mini game, efek suara |
| `Museum_Jejak_Para_Sahabat.md` | Ringkasan materi dan rancangan dalam bentuk teks |
| `README.md` | Panduan proyek |

## Cara membuka

1. Unduh file HTML, lalu buka di Chrome, Edge, Firefox, atau Safari.
2. Ketuk **Mulai jelajah**.
3. Pindah halaman dengan tab, tombol **Kembali/Berikut**, geser layar, atau tombol panah keyboard.
4. Tombol 🔊 di bawah mematikan efek otomatis serta efek di halaman Latihan dan Ilmu.

## Fitur

- Denah museum, peta dan timeline, teka-teki, serta soal.
- Pasar Madinah dan simulasi bagi hasil (qirad).
- Latihan kekuatan: memanah (bisa dimainkan), berkuda, berenang, lari, dan gulat (masih berupa rancangan).
- Rumah Hikmah: penerjemahan ilmu, teka-teki aljabar, dan para ilmuwan.

## Rancangan gameplay

Lobi Hijrah → Perpustakaan (cari clue) → Gerbang → Teka-teki → Kunci Ilmu → sayap berikutnya.
Sesi 5–8 menit per gerbang, co-op 2–4 pemain.

## Prinsip konten

- Nabi dan para sahabat tidak digambarkan, baik rupa maupun suara.
- Ayat Al-Qur'an tidak dijadikan musik latar atau efek suara.
- Tidak ada pembunuhan pemain atau NPC, riba, undian, atau taruhan.
- Status riwayat ditulis apa adanya: sahih, diperselisihkan, atau bersumber dari kitab sirah.

## Rencana teknis Roblox

- Kunci, koin, EXP, jawaban, dan skor dihitung di server.
- Data pemain disimpan dengan session lock.
- Kontrol sentuh untuk HP/tablet; WASD, E, dan klik untuk PC.
- Tahap 1: lobi, perpustakaan, gerbang Badr, pasar kecil.
- Tahap 2: Uhud, Khandaq, Isra Mi'raj.
- Tahap 3: gerbang lainnya.

## Status dan yang perlu diperiksa

- [ ] Uji tampilan dan suara di HP, tablet, dan PC.
- [ ] Pemeriksaan hadits, sirah, dan fikih oleh ustaz atau ahli sirah.
- [ ] Pemeriksaan data ilmuwan dan tanggal sejarah.
- [ ] Pembuatan script Luau dan map di Roblox Studio.

Ini draf riset, bukan pengesahan ahli.

## Waktu sholat dan adzan

- Web: pilih kota atau pakai lokasi perangkat, lalu pilih file adzan dan ketuk **Aktifkan & tes alarm**.
- Roblox: taruh `PrayerTimes.luau` sebagai ModuleScript `ReplicatedStorage/Shared/PrayerTimes`, dan `AdzanClient.client.luau` sebagai LocalScript di `StarterPlayerScripts`. Isi `ADZAN_ID` dan `SUBUH_ID`.
- Di Roblox pemain memilih kota; script tidak membaca lokasi pemain.
- Jadwal adalah perkiraan; cocokkan dengan jadwal Kemenag.
