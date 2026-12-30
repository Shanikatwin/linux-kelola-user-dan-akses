# C1 — Membuat Akun Pengguna dan Group melalui Terminal Linux

## Situasi & Tujuan
Dalam pengelolaan proyek web di Debian 12 (`~/lab-navigasi/projek-web`), saya membutuhkan akun kerja terpisah (`dev-shan`) dan grup khusus (`tim-web`) agar akses pengembangan terpisah dari sesi `root` pada lingkungan `root@zahratjkt2`.

## Perintah, Keluaran, dan Tangkapan Layar

### 1. Membuat grup baru (`tim-web`)
```text
root@zahratjkt2:~# groupadd tim-web
```
![Membuat grup tim-web](./image./1.%20buat%20grup%20baru.png)

### 2. Membuat akun user baru (`dev-shan`)
```text
root@zahratjkt2:~# adduser --disabled-password --gecos "Developer Proyek Web" dev-shan
Adding user `dev-shan' ...
Adding new group `dev-shan' (1002) ...
Adding new user `dev-shan' (1002) with group `dev-shan' (1002) ...
Creating home directory `/home/dev-shan' ...
Copying files from `/etc/skel' ...
Adding new user `dev-shan' to supplemental / extra groups `users' ...
Adding user `dev-shan' to group `users' ...
```
![Membuat akun user dev-shan](./image./2.%20akun%20user%20baru.png)

### 3. Memasukkan user ke grup sekunder `tim-web`
```text
root@zahratjkt2:~# usermod -aG tim-web dev-shan
```
![Memasukkan dev-shan ke grup tim-web](./image./3.%20memasukkan%20user%20.png)

### 4. Verifikasi keberadaan user dan grup
```text
root@zahratjkt2:~# id dev-shan
uid=1002(dev-shan) gid=1002(dev-shan) groups=1002(dev-shan),100(users),1001(tim-web)

root@zahratjkt2:~# getent passwd dev-shan
dev-shan:x:1002:1002:Developer Proyek Web,,,:/home/dev-shan:/bin/bash

root@zahratjkt2:~# getent group tim-web
tim-web:x:1001:dev-shan
```
![Verifikasi keberadaan user dan grup](./image./4.%20verifikasi%20keberadaan%20user.png)
## Penjelasan per Command
- **`groupadd tim-web`**: Membuat grup baru bernama `tim-web` di sistem (tercatat sebagai GID `1001` pada verifikasi `getent group`).
- **`adduser --disabled-password --gecos "Developer Proyek Web" dev-shan`**: Membuat akun pengguna baru `dev-shan` secara interaktif-aman dengan direktori home `/home/dev-shan`, menyalin berkas awal dari `/etc/skel`, membuat grup utama `dev-shan` (`1002`), menambahkan keanggotaan awal `users` (`100`), dan menonaktifkan login password awal (`--disabled-password`).
- **`usermod -aG tim-web dev-shan`**: Menambahkan `dev-shan` ke grup sekunder `tim-web` menggunakan opsi `-a` (append) dan `-G` (supplementary groups) agar keanggotaan grup yang sudah ada tidak tertimpa.
- **`id dev-shan`**: Menampilkan ringkasan identitas aktif akun berupa `uid`, `gid` utama, serta seluruh daftar `groups` yang diikuti.
- **`getent passwd dev-shan`**: Membaca entri akun `dev-shan` dari basis data pengguna sistem (UID, GID, komentar GECOS, direktori home, dan login shell `/bin/bash`).
- **`getent group tim-web`**: Membaca entri grup `tim-web` dari basis data grup sistem untuk memastikan GID `1001` dan daftar anggota (`dev-shan`) sudah terdaftar.

## Keputusan Teknis
Saya memilih membuat akun `dev-shan` dengan opsi `--disabled-password` dan menempatkannya ke grup sekunder `tim-web` menggunakan `usermod -aG` (bukan mengganti grup utamanya), karena menjaga grup primer `dev-shan` (`1002`) serta keanggotaan `users` (`100`) tetap utuh sambil mencegah login berbasis password sebelum konfigurasi akses akhir selesai. Hasilnya saya pastikan langsung dari `id dev-shan`, `getent passwd dev-shan`, dan `getent group tim-web` di `root@zahratjkt2`.
