# C4 — Mengubah Ownership dan Permission File/Direktori Sesuai Kebutuhan

## Yang saya bangun/amati
Pada lab Debian 12, saya menyesuaikan kepemilikan (`ownership`) dan hak akses (`permission`) direktori proyek `/root/lab-navigasi/projek-web` beserta subdirektorinya (`assets`, `logs`, dan `src`) agar sesuai dengan kebutuhan kolaborasi akun kerja `dev-shan` (UID/GID `1002`) dan grup `tim-web` (GID `1001`).

Sebelum perubahan, direktori utama berstatus `drwxrwxr-x` (`root:root`) dan subdirektori di dalamnya masih `drwxr-xr-x` (`root:root`). Unsur khusus yang membedakan keluaran kasus ini dari contoh umum adalah jalur proyek `/root/lab-navigasi/projek-web`, struktur subdirektori `assets`/`logs`/`src`, transisi grup dari `root` ke `tim-web`, serta aktifnya bit `setgid` (`drwxrwsr-x`) pada direktori utama setelah verifikasi.

## Cara kerjanya
1. **Cek kondisi sebelum diubah**
   ```text
   root@zahratjkt2:~# ls -ld ~/lab-navigasi/projek-web
   drwxrwxr-x 5 root root 4096 Dec 27 22:22 /root/lab-navigasi/projek-web

   root@zahratjkt2:~# ls -la ~/lab-navigasi/projek-web
   total 20
   drwxrwxr-x 5 root root 4096 Dec 27 22:22 .
   drwxr-xr-x 3 root root 4096 Dec 27 22:41 ..
   drwxr-xr-x 2 root root 4096 Dec 28 00:21 assets
   drwxr-xr-x 3 root root 4096 Dec 28 00:25 logs
   drwxr-xr-x 3 root root 4096 Dec 28 02:25 src
   ```
   ![Kondisi awal sebelum diubah](./image./1.%20cek%20kondisi%20sebelum%20di%20ubah.png)

2. **Ubah ownership dan permission**
   ```text
   root@zahratjkt2:~# chown -R root:tim-web ~/lab-navigasi/projek-web
   root@zahratjkt2:~# chmod -R u=rwX,g=rwX,o=rX ~/lab-navigasi/projek-web
   root@zahratjkt2:~# chmod 2775 ~/lab-navigasi/projek-web
   ```
   ![Perintah ubah ownership dan permission](./image./2.%20ubah%20ownership.png)

3. **Verifikasi hasil**
   ```text
   root@zahratjkt2:~# ls -ld ~/lab-navigasi/projek-web
   drwxrwsr-x 5 root tim-web 4096 Dec 27 22:22 /root/lab-navigasi/projek-web

   root@zahratjkt2:~# ls -la ~/lab-navigasi/projek-web
   total 20
   drwxrwsr-x 5 root tim-web 4096 Dec 27 22:22 .
   drwxr-xr-x 3 root root    4096 Dec 27 22:41 ..
   drwxrwxr-x 2 root tim-web 4096 Dec 28 00:21 assets
   drwxrwxr-x 3 root tim-web 4096 Dec 28 00:25 logs
   drwxrwxr-x 3 root tim-web 4096 Dec 28 02:25 src
   ```
   ![Verifikasi hasil ownership dan permission](./image./3.%20verifikasi%20hasil.png)

## Satu keputusan teknis
Saya memilih menetapkan kepemilikan `root:tim-web` dengan mode `2775` (`drwxrwsr-x` pada direktori utama dan `drwxrwxr-x` pada `assets`, `logs`, serta `src`) alih-alih `chmod -R 777` atau memindahkan pemilik user ke `dev-shan`, karena kolaborasi cukup dibatasi pada grup `tim-web` sambil menjaga berkas/folder baru mewarisi grup tim melalui `setgid`. Verifikasinya saya pastikan dari kolom grup `tim-web` dan flag `s` pada `ls -ld` serta `ls -la`.
