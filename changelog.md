### v3.4 (Terbaru)
* **Baru:** Pembaruan otomatis status `⏸️ Dinonaktifkan` pada deskripsi `module.prop` saat modul dimatikan melalui pemeriksa *one-shot* di `service.d` (tanpa proses *looping* latar belakang).
* **Peningkatan:** Sentralisasi pembaruan status deskripsi melalui fungsi `update_prop_status()` di `core.sh` dan pembersihan otomatis skrip *watcher* saat `uninstall.sh`.

### v3.3
* **Baru:** Pemindaian otomatis berkas XML `allow-in-power-save` dan `allow-in-data-usage-save` di seluruh partisi sistem dengan `mount --bind`.
* **Baru:** Antarmuka WebUI interaktif dengan tata letak 2 kolom sejajar dan mode perbesar kartu layar penuh.
* **Baru:** Indikator status visual di deskripsi modul beserta penanda `⚠️ Butuh Reboot` setelah instalasi awal.
* **Peningkatan:** Dukungan aktivasi WebUI instan tanpa perlu menunggu *reboot* saat pertama kali di-*flash*.
* **Peningkatan:** Penyimpanan daftar pengecualian (`whitelist.txt`).
