# C2 — Menambahkan Pengguna ke Group yang Sesuai

## Situasi & Tujuan
Pada proyek kerja `~/lab-navigasi/projek-web` di Debian 12 (`root@zahratjkt2`), saya memastikan akun `dev-shan` tergabung ke grup `tim-web` agar kolaborasi berkas proyek dapat berjalan tanpa menggunakan `root` maupun mengubah grup utamanya.

## Perintah, Keluaran, dan Tangkapan Layar

### 1. Pengecekan awal keanggotaan grup
```text
root@zahratjkt2:~# id dev-shan
uid=1002(dev-shan) gid=1002(dev-shan) groups=1002(dev-shan),100(users),1001(tim-web)

root@zahratjkt2:~# groups dev-shan
dev-shan : dev-shan users tim-web

root@zahratjkt2:~# getent group tim-web
tim-web:x:1001:dev-shan
```
![Cek keanggotaan awal](./image./1.%20cek%20keanggotaan.png)

### 2. Menambahkan `dev-shan` ke grup `tim-web`
```text
root@zahratjkt2:~# usermod -aG tim-web dev-shan
```
![Menambahkan dev-shan ke grup tim-web](./image./2.%20tambah%20dev%20shan%20.png)

### 3. Verifikasi keanggotaan setelah perintah dijalankan
```text
root@zahratjkt2:~# id dev-shan
uid=1002(dev-shan) gid=1002(dev-shan) groups=1002(dev-shan),100(users),1001(tim-web)

root@zahratjkt2:~# groups dev-shan
dev-shan : dev-shan users tim-web

root@zahratjkt2:~# getent group tim-web
tim-web:x:1001:dev-shan
```
![Verifikasi keanggotaan setelah perubahan](./image./3.%20verifikasi%20keanggotaan%20.png)

## Penjelasan per Command
- **`id dev-shan`**: Menampilkan `uid`, `gid` utama, dan daftar grup yang diikuti `dev-shan`.
- **`groups dev-shan`**: Menampilkan daftar nama grup milik `dev-shan` secara ringkas.
- **`getent group tim-web`**: Memeriksa entri grup `tim-web` (GID `1001`) beserta daftar anggotanya di basis data grup sistem.
- **`usermod -aG tim-web dev-shan`**: Menambahkan `dev-shan` ke grup sekunder `tim-web` (`-a` untuk append, `-G` untuk supplementary groups) tanpa menghapus grup yang sudah ada.

## Alasan Kesesuaian Group
Grup `tim-web` sesuai untuk `dev-shan` karena membatasi kolaborasi hanya pada anggota tim proyek web, sehingga lebih terarah dibanding `users` yang umum dan lebih aman dibanding `root`.

## Keputusan Teknis
Saya memutuskan memakai `usermod -aG tim-web dev-shan` (grup sekunder) alih-alih mengganti grup utama (`-g`) atau menimpa daftar grup tanpa `-a`, karena mempertahankan grup primer `dev-shan` (`1002`) dan keanggotaan `users` (`100`) mencegah terputusnya akses lama. Hasilnya saya periksa melalui `id dev-shan`, `groups dev-shan`, dan `getent group tim-web`.
