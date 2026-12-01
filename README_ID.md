# BORUTO APK SAMP
Starter Flutter launcher Android bertema hitam-biru.

## Build APK dari HP dengan GitHub Actions
1. Buat repository GitHub `boruto-samp`.
2. Ekstrak ZIP ini di HP, lalu upload **isi folder** ke root repository. Pastikan `.github/workflows/build-apk.yml` ikut diunggah.
3. Buka tab Actions, pilih `Build BORUTO SAMP APK`, tekan `Run workflow`.
4. Setelah selesai, buka run dan unduh artifact `BORUTO-SAMP-APK`.
5. Ekstrak artifact ZIP dan instal `app-release.apk`.

## Catatan koneksi
Tombol Connect menyimpan host/port dan mencoba membuka URI `samp://HOST:PORT`. Skema deep-link tidak universal; harus sesuai klien SAMP Android yang dipakai. Jika tidak didukung, perlu integrasi sesuai dokumentasi klien. Aplikasi ini bukan game SAMP dan tidak menyertakan file game/server.
