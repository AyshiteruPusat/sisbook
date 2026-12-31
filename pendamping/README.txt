PENDAMPING AYSHITERU OFFICE (LAPTOP WINDOWS)
============================================

Gunanya: tombol Buka di website kantor membuka Muse
karyawan di Chromium/Chrome laptop, tiap karyawan
profilnya sendiri-sendiri. Tidak jalan di latar:
tutup jendelanya, selesai.

CARA PASANG (sekali saja)
-------------------------
1. Unduh 2 berkas ini, taruh satu folder:
   - Pasang-Pendamping.bat
   - Buka-Muse.ps1
2. Klik dua kali Pasang-Pendamping.bat.
3. Kembali ke website kantor, klik Buka pada karyawan.
   Kalau browser bertanya, pilih Izinkan.
4. Login Muse karyawan sekali di jendela yang terbuka.
   Sesudah itu login tersimpan di profil karyawan itu.

Syarat: Google Chrome atau Chromium terpasang di laptop.

CATATAN
-------
- Profil tiap karyawan ada di:
  %LOCALAPPDATA%\AyshiteruOffice\profiles\<id karyawan>
- Pendamping hanya terdaftar untuk pengguna Windows ini.
- Mau copot: hapus folder %LOCALAPPDATA%\AyshiteruOffice
  dan kunci registri HKCU\Software\Classes\ayshiteru-office.
