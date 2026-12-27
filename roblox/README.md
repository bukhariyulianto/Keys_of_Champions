# Jejak Cahaya: Museum Para Sahabat Nabi (Tahap 1)

## Menjalankan
1. Ekstrak, buka folder ini di VS Code (ekstensi Rojo terpasang).
2. Jalankan `rojo serve`.
3. Di Roblox Studio buka Baseplate, hapus Baseplate dan SpawnLocation bawaan, lalu Plugins > Rojo > Connect.
4. Tekan Play.

Simpan data di Studio: publish place dulu, lalu aktifkan Game Settings > Security > Enable Studio Access to API Services.

## Cara tes
1. Ketuk gerbang tanpa membaca buku: diminta mencari clue.
2. Baca dua buku, ketuk gerbang, pilih jawaban salah, lalu (setelah 2 detik) jawaban benar: Kunci jadi 1.
3. Stop lalu Play lagi (setelah publish + API aktif): Kunci tetap 1.
4. Start Server dengan 2 pemain: clue dan kunci terpisah per pemain.

Kontrol: gerak bawaan Roblox; interaksi tahan tombol di layar (HP/tablet), E (PC). Cek juga lewat Device Emulator.

## Tambahan
- Gerbang Badr (kiri), Hijrah (tengah), Isra Mi'raj (kanan).
- Pasar: di Lapak Kurma, jawab sesuai keadaan barang; 5 kali jujur memberi bonus.
- Panahan: di Garis Panah, lepas saat papan merah melewati garis putih; 5 panah per ronde.
- Co-op: Start Server 2 pemain, keduanya ketuk Papan Co-op, baca clue masing-masing, berdiri di gerbang.
- Suara: efek bawaan Roblox; latar angin diisi lewat AMBIENT_ID di src/client.

Koin dan skor panahan belum disimpan (hanya kunci). Teks clue perlu dicek ustaz.
