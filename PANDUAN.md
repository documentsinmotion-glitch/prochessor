# Pro-Chessor — online di Vercel (Supabase)

Isi folder: `index.html` (game + supabase-js sudah tertanam), `config.js` (isi 2 nilai), `supabase.sql`, `vercel.json`.

## 1. Supabase (gratis, ±5 menit)
1. supabase.com → New project.
2. **Authentication → Sign In / Providers → "Allow anonymous sign-ins" = ON.** (Dipakai untuk ID pemain di Hall of Fame. Tanpa ini game online tetap jalan, hanya Hall of Fame yang kosong.)
3. **SQL Editor** → tempel isi `supabase.sql` → Run.
4. **Project Settings → API**: salin *Project URL* dan *anon/publishable key* ke `config.js`. Jangan pernah memakai kunci `service_role`.
5. Realtime: biarkan pengaturan bawaan (Broadcast & Presence pada channel publik aktif). Jika Anda pernah mengaktifkan "Enable private-only channels" di Realtime Settings, matikan.

## 2. Vercel
- Dashboard: Add New → Project → seret folder ini (Framework: **Other**, tanpa build command, output directory `.`),
- atau terminal di dalam folder ini: `npx vercel --prod`.

## 3. Uji
Buka URL Vercel di dua browser/perangkat, buat profil berbeda, masuk **Online Lobby** → keduanya muncul di daftar. Nyalakan "Wait for a challenge" di satu sisi, tantang dari sisi lain.

## Catatan
- Tidak ada syarat Contributor/login claude.ai: siapa pun dengan URL bisa bermain.
- Tanpa akun server, rating di Hall of Fame bisa dimanipulasi pemain sendiri (hanya barisnya sendiri, dibatasi RLS dan constraint). Cukup untuk santai, bukan untuk turnamen.
- Batas gratis Supabase (koneksi realtime bersamaan, pesan/detik) cukup untuk puluhan pemain.
- Mengganti backend lain: ubah hanya `src/claude-shim.js` (antarmuka room/db/user), lalu `node tools/build.js --vercel vercel/index.html` (butuh `npm i @supabase/supabase-js`; set `SB_UMD` ke `dist/umd/supabase.js` bila lokasinya berbeda).

---
## Update ke Pro-Chessor (sudah pernah deploy)
1. Timpa semua file di folder project Vercel/GitHub dengan isi folder ini, **KECUALI `config.js`** — pertahankan `config.js` Anda yang sudah berisi URL & anon key Supabase.
2. Deploy ulang. Profil lama tetap aman (kunci penyimpanan internal tidak berubah).

---
## Wi-Fi Versus dengan PIN 6 digit
Menu **Wi-Fi Versus** sekarang memakai **PIN 6 digit** saja.
1. Kedua perangkat tersambung ke Wi-Fi yang sama (hotspot HP juga bisa).
2. Pemain A pilih **Host a match** → muncul PIN 6 digit (berlaku 3 menit).
3. Pemain B pilih **Join a match** → ketik PIN itu. Selesai, lobi Wi-Fi terbuka otomatis.
PIN hanya dipakai untuk "memperkenalkan" kedua perangkat lewat server online Anda (butuh internet sebentar dan Supabase sudah terisi). Setelah terhubung, game berjalan langsung antar-perangkat lewat Wi-Fi. Jika server belum diisi atau internet mati, layar otomatis memakai cara lama (QR / kode tempel; tombol "No internet? Use a QR / code").
Catatan: Wi-Fi tamu/publik yang memblokir antar-perangkat (client isolation) bisa menggagalkan koneksi; hotspot HP biasanya aman.

---
## Fitur baru: Chat dalam game
Saat bermain online (juga Wi-Fi Versus dan saat menonton), panel kanan punya tab **Chat** (tombol **Chat** / tombol Y / L-R untuk pindah tab). Ada 7 emoji cepat, kotak pengetikan (Enter = kirim, maks. 120 karakter), lencana pesan belum dibaca, tombol **Mute** dan **Filter** kata kasar. Pesan penonton diberi tanda 👁. Tidak butuh tabel/SQL tambahan: memakai kanal realtime yang sama dengan permainan.

---
## Pengaturan Server di dalam aplikasi (tanpa build ulang)
Menu **Settings → Online Server** atau tombol **⚙ Server Settings** di Online Lobby: isi *Project URL* dan *anon key* Supabase, tekan **Test connection** (menguji: server terjangkau, key diterima, login anonim, dan Realtime), lalu **Save & Reload**. Nilai ini tersimpan di aplikasi dan lebih diutamakan daripada `config.js`. Jika uji gagal, pesan di bawahnya menyebut penyebab dan perbaikannya.

## Mode performa
Settings → **Visual Effects**: *Auto* (HP otomatis memakai mode ringan), *Full*, *Light · fastest*, *Off*. Mode ringan menonaktifkan blur, bayangan berat, dan animasi yang berulang terus.

## Mode Vs. Bot: Quick Match & Career Mode
- **Quick Match**: pilih tingkat kesulitan (Beginner–Master), main satu game. Setelah selesai ada pilihan **Next Match** (kesulitan sama, game baru), **Rematch** (bot sama, sisi bertukar) dan **Quit Match**.
- **Career Mode**: 500 stage dari Rookie sampai **God Mode**. Menang di stage yang sedang berjalan → naik ke stage berikutnya; kalah/seri → tetap di stage yang sama. Stage tersimpan per pemain, sesi berikutnya lanjut dari stage terakhir. Stage yang sudah dilewati boleh dimainkan ulang (tidak mengubah progres).
- **Puzzle**: pilih level (L1 Novice … L6 Legend); puzzle keluar acak dari level itu. Setelah semua puzzle satu level selesai, otomatis lanjut ke level berikutnya. "Browse all puzzles by pack" tetap tersedia.
- Ikon/logo baru: chip CPU berpin emas, papan catur ebony-maple, kuda emas dan perak berhadapan.
