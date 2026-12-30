# Linux Kelola User dan Akses (LINUX-02)

Repositori dokumentasi dan praktik administrasi pengguna, grup, *ownership*, *permission*, serta pengujian akses pada **Debian GNU/Linux 12** (`root@zahratjkt2`).

## Bahan Praktik
* **Lingkungan:** Debian GNU/Linux 12 dengan akses `root` untuk konfigurasi lab.
* **Akun & Grup Uji:**
  * `dev-shan` (UID/GID `1002`, grup sekunder `users` `100` dan `tim-web` `1001`)
  * `tim-web` (GID `1001`)
  * `nobody` (UID/GID `65534`, `nogroup` — simulasi pengguna di luar grup tim)
* **Direktori Kerja:**
  * Proyek awal: `/root/lab-navigasi/projek-web` (`assets`, `logs`, `src`)
  * Kolaborasi & uji akses lintas user: `/srv/lab-projek-web/src` (mode `2775` / `setgid`, grup `tim-web`)

## Peta Materi (C1–C6)

| Kode | Materi | Folder Praktik |
| :--- | :--- | :--- |
| **C1** | Membuat user dan grup | [01-Membuat-user-dan-grup](https://github.com/Shanikatwin/linux-kelola-user-dan-akses/tree/b151e1bf25821c626ae09fedcb2530fcc14be0aa/Practiced./01-Membuat-user-dan-grup.) |
| **C2** | Menambahkan pengguna ke grup | [02-Menambahkan-pengguna-ke-grup](https://github.com/Shanikatwin/linux-kelola-user-dan-akses/tree/b151e1bf25821c626ae09fedcb2530fcc14be0aa/Practiced./02-Menambahkan-pengguna-ke-grup.) |
| **C3** | Permission Read, Write, Execute | [03-Permission-Read-Write-Execute](https://github.com/Shanikatwin/linux-kelola-user-dan-akses/tree/b151e1bf25821c626ae09fedcb2530fcc14be0aa/Practiced./03-Permission-Read-Write-Execute.) |
| **C4** | Mengubah ownership dan permission file/direktori | [04-Mengubah-Ownership-dan-Permission-file](https://github.com/Shanikatwin/linux-kelola-user-dan-akses/tree/b151e1bf25821c626ae09fedcb2530fcc14be0aa/Practiced./04-Mengubah-Ownership-dan-Permission-file.) |
| **C5** | Uji akses dengan pengguna berbeda | [05-Uji-Akses-Pengguna-Berbeda](https://github.com/Shanikatwin/linux-kelola-user-dan-akses/tree/b151e1bf25821c626ae09fedcb2530fcc14be0aa/Practiced./05-Uji-Akses-Pengguna-Berbeda.) |
| **C6** | Alasan pemilihan konfigurasi hak akses | [06- alasan pemilihan konfigurasi hak akses](https://github.com/Shanikatwin/linux-kelola-user-dan-akses/tree/b151e1bf25821c626ae09fedcb2530fcc14be0aa/Practiced./06-%20alasan%20pemilihan%20konfigurasi%20hak%20akses.) |

## Struktur Proyek

```text
linux-kelola-user-dan-akses/
├── README.md
├── main idea/
│   └── learned.md
├── scripts/
│   └── setup-lab-akses.sh
└── Practiced./
    ├── 01-Membuat-user-dan-grup./
    │   ├── README.md
    │   └── image./
    ├── 02-Menambahkan-pengguna-ke-grup./
    │   ├── README.md
    │   └── image./
    ├── 03-Permission-Read-Write-Execute./
    │   ├── README.md
    │   └── image./
    ├── 04-Mengubah-Ownership-dan-Permission-file./
    │   ├── README.md
    │   └── image./
    ├── 05-Uji-Akses-Pengguna-Berbeda./
    │   ├── README.md
    │   └── image./
    └── 06- alasan pemilihan konfigurasi hak akses./
        ├── README.md
        └── image./
```

## Cara Praktik
1. **Pahami inti konsep terlebih dahulu:** baca ringkasan capaian C1–C6 di [`main idea/learned.md`](./main%20idea/learned.md).
2. **Kerjakan berurutan dari C1 ke C6:** buka tiap folder di `Practiced./`, cek perintah dan tangkapan layar di `image./`, lalu bandingkan dengan keluaran terminal di lab Debian 12 milikmu.
3. **Jalankan otomasi uji (opsional):** gunakan `scripts/setup-lab-akses.sh` sebagai `root` untuk menyiapkan grup/user, menerapkan `setgid` `2775`, menguji `dev-shan` vs `nobody`, dan membersihkan berkas uji.
4. **Jaga kebersihan & privasi:** hapus berkas uji sementara (`rm -f`) setelah verifikasi, dan samarkan nama *host* atau data sensitif saat menyalin bukti ke formulir eksternal.
