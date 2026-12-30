# C3 — Arti Permission Read, Write, dan Execute (User, Group, Others)

## Situasi & Tujuan
Pada lingkungan Debian 12, saya memeriksa dan menguji permission direktori proyek `/root/lab-navigasi/projek-web` (beserta subdirektori `assets`, `logs`, dan `src`) yang berkaitan dengan rencana kolaborasi akun kerja `dev-shan` dan grup `tim-web`. Tujuannya memastikan arti `r`, `w`, dan `x` dipahami dari keluaran sistem nyata sebelum membuka akses tulis bersama.

## Perintah, Keluaran, dan Tangkapan Layar

### 1. Pemeriksaan izin awal direktori dan subdirektori
```text
root@zahratjkt2:~# ls -ld ~/lab-navigasi/projek-web
drwxr-xr-x 5 root root 4096 Dec 27 22:22 /root/lab-navigasi/projek-web

root@zahratjkt2:~# ls -la ~/lab-navigasi/projek-web
total 20
drwxr-xr-x 5 root root 4096 Dec 27 22:22 .
drwxr-xr-x 3 root root 4096 Dec 27 22:41 ..
drwxr-xr-x 2 root root 4096 Dec 27 00:21 assets
drwxr-xr-x 3 root root 4096 Dec 27 00:25 logs
drwxr-xr-x 3 root root 4096 Dec 27 02:25 src
```
![Cek izin awal direktori proyek-web](./image./1.%20cek%20izin.png)

### 2. Pemeriksaan representasi oktal dan kepemilikan (`stat`)
```text
root@zahratjkt2:~# stat -c '%n | mode=%a (%A) | uid=%u:%U | gid=%g:%G' ~/lab-navigasi/projek-web ~/lab-navigasi/projek-web/*
/root/lab-navigasi/projek-web | mode=755 (drwxr-xr-x) | uid=0:root | gid=0:root
/root/lab-navigasi/projek-web/assets | mode=755 (drwxr-xr-x) | uid=0:root | gid=0:root
/root/lab-navigasi/projek-web/logs | mode=755 (drwxr-xr-x) | uid=0:root | gid=0:root
/root/lab-navigasi/projek-web/src | mode=755 (drwxr-xr-x) | uid=0:root | gid=0:root
```
![Cek representasi oktal dengan stat](./image./2.%20cek%20representasi.png)

### 3. Uji coba penyesuaian izin grup dan verifikasi
```text
root@zahratjkt2:~# chmod g+w ~/lab-navigasi/projek-web
root@zahratjkt2:~# ls -ld ~/lab-navigasi/projek-web
drwxrwxr-x 5 root root 4096 Dec 27 22:22 /root/lab-navigasi/projek-web
```
![Uji coba penyesuaian permission dengan chmod g+w](./image./3.%20uji%20coba%20penyesuaian.png)

## Arti `r`, `w`, dan `x` pada Kasus Nyata

| Cakupan | Arti pada Direktori (`d...`) | Arti pada Berkas Reguler (`-...`) | Temuan pada Kasus Saya |
| :--- | :--- | :--- | :--- |
| **User (`u`)** | Melihat daftar nama entri (`r`), membuat/menghapus entri (`w`), melintasi/masuk folder (`x`). | Membaca isi berkas (`r`), mengubah isi berkas (`w`), menjalankan program/skrip (`x`). | `uid=0:root`, `rwx` aktif (`7`). |
| **Group (`g`)** | Melihat nama entri (`r`), menambah/menghapus entri jika `w` aktif, melintasi folder (`x`). | Membaca/mengubah/menjalankan sesuai bit grup. | Awalnya `gid=0:root` (`r-x`), berubah menjadi `rwxr-x` setelah `chmod g+w`. |
| **Others (`o`)** | Melihat nama entri & melintasi jika `r-x`, tidak dapat mengubah struktur tanpa `w`. | Membaca/menjalankan jika diizinkan, tidak dapat mengubah isi. | Tetap `r-x` (`5`) agar pihak luar tidak bisa menulis. |

## Satu Keputusan Teknis
Saya memilih menguji `chmod g+w ~/lab-navigasi/projek-web` (menjadikan mode `drwxrwxr-x`) alih-alih membuka akses tulis ke `others` (`chmod 777`), karena kolaborasi cukup dibatasi ke level grup; sekaligus dari keluaran `stat` dan `ls -ld` saya mencatat bahwa izin grup saja belum cukup untuk `dev-shan` selama grup direktori masih `root` (`gid=0`), sehingga langkah berikutnya perlu mengubah grup ke `tim-web` (`chgrp`).
