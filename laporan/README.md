# Laporan Semua Akun Muse

Satu berkas JSON per akun di folder `akun/`. Website sisbook membaca
`index.json`, lalu semua berkas akun di dalamnya.

## Cara karyawan mengirim laporan

Karyawan tidak memegang token GitHub, kata sandi, cookie, atau kunci
server. Tab Sisbook di Ayshiteru Office meminta laporan ke akun Muse
karyawan. Karyawan membalas satu blok `sisbook-json` berisi data di
bawah ini. Aplikasi meneruskannya ke backend kantor dengan identitas
akun karyawan itu. Backend yang memeriksa dan menulis berkas akunnya
ke repo ini memakai kredensial server.

## Isi laporan

- `akun`: nama akun, atas nama siapa, username, status, terakhir laporan.
- `garapan[]`: nama garapan, kategori, status, sudah mengerjakan berapa,
  satuan, laporan `harian`, `mingguan`, `bulanan`, kendala, dan
  sosmed yang diblokir pada garapan itu.
- `kendala[]`: kendala umum akun.
- `sosmed_diblokir[]`: layanan, username, status blokir/suspend.
- `airdrop[]`: nama airdrop, yang mengerjakan, tanggal pengumuman
  pemenang, tanggal giveaway, tanggal pembagian hadiah/token, status.

Kategori yang disetujui Boss hanya Trading dan Sosial Media
pr.social. Garapan lain tetap Garapan Lain sampai Boss menyetujui
di chat utama. Angka yang belum ada ditulis `null` atau daftar
kosong, tidak dikarang.
