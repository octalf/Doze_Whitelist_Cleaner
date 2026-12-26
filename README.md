Doze Whitelist Cleaner Pro

Modul Magisk / KernelSU (Next) / APatch untuk memindai dan membersihkan daftar Android Doze Whitelist (deviceidle) secara menyeluruh—baik pada tingkat berkas XML sistem di berbagai partisi maupun saat runtime—dilengkapi dengan antarmuka WebUI interaktif untuk pengelolaan daftar pengecualian yang mudah dan cepat.

✨ Fitur Utama

• Pemindaian Seluruh Partisi & mount --bind Systemless: Memindai otomatis tag <allow-in-power-save> dan <allow-in-data-usage-save> di direktori etc/sysconfig serta etc/permissions pada partisi /system, /vendor, /product, /system_ext, /odm, /my_product, dan /oem, lalu menerapkan mount --bind secara systemless sebelum system_server berjalan.
• Pembersihan Runtime Otomatis & Instan: Menghapus aplikasi pihak ketiga maupun sistem yang tidak dikecualikan dari dumpsys deviceidle whitelist dan sys-whitelist saat booting (service.sh) maupun secara manual tanpa perlu reboot.
• WebUI Terintegrasi (webroot/):
	• Memantau statistik real-time (jumlah XML ter-bind, paket terblokir, paket dikecualikan, dan whitelist aktif).
	• Menambah atau menghapus paket pengecualian (whitelist.txt) dengan satu ketukan.
	• Tampilan kartu 2 kolom sejajar dan mode Perbesar Layar Penuh (expandable cards) untuk membaca daftar paket dan log eksekusi dengan leluasa.
• Konfigurasi Persisten: Daftar pengecualian (/data/adb/doze_cleaner/whitelist.txt) dan tautan kustom (/data/adb/doze_cleaner/link.txt) disimpan secara terpisah sehingga tidak hilang saat modul diperbarui.
• Aktivasi Instan & Dukungan Update Online: Langsung dapat dikonfigurasi melalui WebUI sesaat setelah flashing (dengan indikator status Butuh Reboot hingga perangkat dimulai ulang) serta mendukung pembaruan otomatis via updateJson.

🛠️ Kompatibilitas

• Root Manager: KernelSU / KernelSU Next, APatch, dan Magisk (v20.4+).
• Akses WebUI: Bawaan di KernelSU / APatch, atau melalui aplikasi pendamping KSU WebUI / WebUI X pada Magisk.

📂 Lokasi Konfigurasi & Log


Jalur Berkas	Fungsi
/data/adb/doze_cleaner/whitelist.txt	Daftar nama paket yang dikecualikan (dilindungi dari pembersihan Doze).
/data/adb/doze_cleaner/blocked_packages.list	Daftar seluruh paket yang berhasil diblokir dari XML partisi dan runtime.
/data/adb/doze_cleaner/mounted_xml.list	Daftar berkas XML partisi yang aktif ditimpa via mount --bind.
/data/adb/doze_cleaner/cleaner.log	Catatan waktu dan detail eksekusi pembersihan terakhir.

📂 Lokasi Konfigurasi & LogEkspor ke Spreadsheet

🚀 Cara Pemasangan

1. Unduh file .zip rilis terbaru dari halaman Releases.
2. Buka aplikasi manajer root Anda → masuk ke tab Modul → pilih Instal dari penyimpanan.
3. Pilih file .zip modul dan tunggu hingga proses instalasi selesai.
4. Anda dapat langsung membuka WebUI untuk mengatur daftar pengecualian, lalu lakukan Reboot perangkat untuk mengaktifkan mount --bind sejak awal sistem berjalan.

⚠️ Catatan Penting

• Secara bawaan, modul ini sudah melindungi layanan inti sistem dan notifikasi penting (seperti Google Play Services, sistem telepon/SMS, jam/alarm, dan layanan push bawaan).
• Jika terdapat aplikasi pesan instan atau perbankan yang notifikasinya terlambat saat layar mati, cukup tambahkan nama paketnya ke dalam Daftar Pengecualian melalui WebUI dan jalankan pembersihan ulang.