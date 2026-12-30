# Laporan Semua Akun Muse

Website sisbook terkunci kode lisensi yang sama dengan aplikasi
Ayshiteru Office. Data laporan tiap lisensi disimpan di backend
kantor (Neon) dan hanya tampil sesudah kode lisensi lisensi itu
dimasukkan. Data laporan tidak ditaruh sebagai JSON publik di
repo ini, karena repo website ini publik.

Repo ini hanya berisi website dan format laporan
(`contoh-format.json`, contoh kosong bukan data karyawan).

## Cara karyawan mengirim laporan

Karyawan tidak memegang token GitHub, kata sandi, cookie, atau
kunci server. Tab Sisbook di Ayshiteru Office meminta laporan ke
akun Muse karyawan. Karyawan membalas satu blok `sisbook-json`.
Aplikasi meneruskannya ke backend kantor dengan identitas akun
karyawan itu dan lisensi kantor yang aktif. Backend menyimpan
laporan itu untuk lisensi tersebut saja.

## Isi laporan

- `garapan[]`: nama garapan, kategori, status, sudah
  mengerjakan berapa, satuan, laporan `harian`, `mingguan`,
  `bulanan`, kendala, dan sosmed yang diblokir pada garapan itu.
- `kendala[]`: kendala umum akun.
- `sosmed_diblokir[]`: layanan, username, status blokir/suspend.
- `airdrop[]`: nama airdrop, yang mengerjakan, tanggal
  pengumuman pemenang, tanggal giveaway, tanggal pembagian
  hadiah/token, status.

Nama akun, atas nama siapa, dan username diambil backend dari
akun karyawan terdaftar, bukan dari isi laporan.

Kategori yang disetujui Boss hanya Trading dan Sosial Media
pr.social. Garapan lain tetap Garapan Lain sampai Boss
menyetujui di chat utama. Angka yang belum ada ditulis `null`
atau daftar kosong, tidak dikarang.
