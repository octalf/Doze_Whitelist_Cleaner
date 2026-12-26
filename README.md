# Doze Whitelist Cleaner Pro

Modul root *systemless* untuk **Magisk**, **KernelSU (Next)**, dan **APatch** yang dirancang untuk memindai serta membersihkan daftar **Android Doze Whitelist** (`deviceidle`) secara menyeluruh—baik pada tingkat berkas XML sistem di berbagai partisi maupun saat *runtime*—dilengkapi dengan antarmuka **WebUI interaktif** untuk mengelola daftar pengecualian secara instan.

---

### ✨ Fitur Utama
* **Pemindaian Seluruh Partisi & `mount --bind` Systemless:** Memindai otomatis tag `<allow-in-power-save>` dan `<allow-in-data-usage-save>` di dalam folder `etc/sysconfig` serta `etc/permissions` pada partisi `/system`, `/vendor`, `/product`, `/system_ext`, `/odm`, `/my_product`, dan `/oem`, lalu menerapkan `mount --bind` secara *systemless* sebelum `system_server` berjalan.
* **Pembersihan Runtime Otomatis & Instan:** Menghapus aplikasi pihak ketiga maupun bawaan sistem yang tidak dilindungi dari `dumpsys deviceidle whitelist` dan `sys-whitelist` secara otomatis saat *booting* (`service.sh`) maupun kapan saja tanpa perlu *reboot*.
* **Antarmuka WebUI Terintegrasi (`webroot/`):**
  * Memantau statistik *real-time* (jumlah XML yang di-*bind*, paket terblokir, paket dikecualikan, dan *whitelist* aktif saat ini).
  * Menambah atau menghapus paket pengecualian (`whitelist.txt`) hanya dengan satu ketukan.
  * Tata letak 2 kolom sejajar dan mode **Perbesar Layar Penuh** (*expandable cards*) untuk membaca daftar paket dan log eksekusi dengan leluasa.
* **Konfigurasi Persisten:** Daftar pengecualian (`/data/adb/doze_cleaner/whitelist.txt`) dan tautan kustom header (`/data/adb/doze_cleaner/link.txt`) disimpan di luar folder modul sehingga tetap aman saat modul diperbarui.
* **Aktivasi Instan Sebelum Reboot & Dukungan Update Online:** Langsung dapat diakses dan dikonfigurasi melalui WebUI sesaat setelah *flashing* (dengan indikator status *Butuh Reboot* hingga perangkat dimulai ulang) serta mendukung pembaruan otomatis dari GitHub melalui `updateJson`.

---

### 🛠️ Kompatibilitas
* **Manajer Root:** KernelSU / KernelSU Next, APatch, dan Magisk (v20.4+).
* **Dukungan WebUI:** Bawaan di KernelSU / APatch, atau menggunakan aplikasi pendamping **KSU WebUI / WebUI X** pada Magisk.

---

### 📂 Lokasi Konfigurasi & Log

| Jalur Berkas | Fungsi |
| :--- | :--- |
| `/data/adb/doze_cleaner/whitelist.txt` | Daftar nama paket yang dikecualikan (dilindungi dari pembersihan Doze). |
| `/data/adb/doze_cleaner/blocked_packages.list` | Daftar seluruh paket yang berhasil diblokir dari XML partisi dan *runtime*. |
| `/data/adb/doze_cleaner/mounted_xml.list` | Daftar berkas XML partisi yang aktif ditimpa menggunakan `mount --bind`. |
| `/data/adb/doze_cleaner/cleaner.log` | Catatan waktu dan detail eksekusi pembersihan terakhir. |
| `/data/adb/doze_cleaner/link.txt` | Konfigurasi URL tujuan saat logo header di WebUI diketuk. |

---

### 🚀 Cara Pemasangan
1. Unduh file `.zip` rilis terbaru dari halaman **Releases**.
2. Buka aplikasi manajer root Anda → masuk ke tab **Modul** → pilih **Instal dari penyimpanan**.
3. Pilih dan *flash* file `.zip` modul.
4. *(Opsional)* Buka **WebUI** segera setelah instalasi selesai untuk mengatur daftar pengecualian, lalu lakukan **Reboot** perangkat untuk mengaktifkan `mount --bind` sejak awal sistem dinyalakan.

---

### ⚠️ Catatan Penting
* Komponen inti sistem dan layanan notifikasi penting (seperti Google Play Services, layanan telepon/SMS, jam/alarm, dan layanan *push* bawaan) sudah dilindungi secara bawaan.
* Apabila terdapat aplikasi pesan instan atau perbankan yang notifikasinya terlambat masuk saat layar mati, cukup tambahkan nama paketnya ke dalam **Daftar Pengecualian** melalui WebUI dan jalankan pembersihan ulang.
