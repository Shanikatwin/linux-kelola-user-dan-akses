# C5 — Menguji Akses Menggunakan Pengguna yang Berbeda

## Yang saya bangun/amati
Pada lab Debian 12, saya menguji hasil konfigurasi kepemilikan dan izin direktori menggunakan dua pengguna berbeda: `dev-shan` (UID/GID `1002`, anggota grup sekunder `tim-web` `1001`) dan `nobody` (`nogroup`, di luar `tim-web`).

Direktori induk `/root` ternyata tertutup (`drwx------`), sehingga pengujian kolaborasi dipindahkan ke jalur terpisah `/srv/lab-projek-web/src` dengan kepemilikan `root:tim-web` dan mode `2775` (`setgid`). Unsur khusus pada keluaran kasus ini terlihat dari berkas `uji-dev-shan.txt` yang otomatis mewarisi grup `tim-web` saat dibuat oleh `dev-shan`, lalu terbaca oleh `nobody` melalui `ls`, tetapi pembuatan `uji-nobody.txt` ditolak dengan `Permission denied`.

## Cara kerjanya
1. **Cek izin direktori induk `/root`**
   ```text
   root@zahratjkt2:~# ls -ld /root
   drwx------ 7 root root 4096 Dec 29 21:25 /root
   ```
   ![Cek izin direktori induk /root](./image./1.%20cek%20izin%20direktori.png)

2. **Setup direktori uji kolaborasi di `/srv/lab-projek-web/src`**
   ```text
   root@zahratjkt2:~# mkdir -p /srv/lab-projek-web/src
   root@zahratjkt2:~# chown -R root:tim-web /srv/lab-projek-web
   root@zahratjkt2:~# chmod 2775 /srv/lab-projek-web /srv/lab-projek-web/src
   ```
   ![Setup ownership dan permission direktori uji](./image./2.%20uji%20akses.png)

3. **Uji sebagai `dev-shan` (berhasil menulis & mewarisi grup `tim-web`)**
   ```text
   root@zahratjkt2:~# su -s /bin/bash dev-shan -c 'id; touch /srv/lab-projek-web/src/uji-dev-shan.txt; ls -la /srv/lab-projek-web/src'
   uid=1002(dev-shan) gid=1002(dev-shan) groups=1002(dev-shan),100(users),1001(tim-web)
   -rw-r--r-- 1 dev-shan tim-web 0 Dec 30 00:16 uji-dev-shan.txt
   ```
   ![Uji akses sebagai dev-shan](./image./3.%20uji%20sebagain%20dev%20shan.png)

4. **Uji sebagai `nobody` (baca bisa, tulis ditolak)**
   ```text
   root@zahratjkt2:~# su -s /bin/bash nobody -c 'id; ls /srv/lab-projek-web/src; touch /srv/lab-projek-web/src/uji-nobody.txt'
   uid=65534(nobody) gid=65534(nogroup) groups=65534(nogroup)
   uji-dev-shan.txt
   touch: cannot touch '/srv/lab-projek-web/src/uji-nobody.txt': Permission denied
   ```
   ![Uji akses sebagai nobody](./image./4.%20uji%20sebagai%20nobody.png)

5. **Pembersihan berkas uji**
   ```text
   root@zahratjkt2:~# rm -f /srv/lab-projek-web/src/uji-dev-shan.txt
   ```
   ![Pembersihan berkas uji](./image./5.%20remove.png)

### Penjelasan per perintah
* `ls -ld /root`: memeriksa izin dan pemilik direktori `/root` (`drwx------`), membuktikan pengguna non-root tidak bisa melintasi jalur di bawahnya.
* `mkdir -p /srv/lab-projek-web/src`: membuat direktori kolaborasi beserta subdirektori `src` di jalur terpisah dari `/root`.
* `chown -R root:tim-web /srv/lab-projek-web`: menetapkan pemilik `root` dan grup `tim-web` secara rekursif ke seluruh pohon direktori uji.
* `chmod 2775 /srv/lab-projek-web /srv/lab-projek-web/src`: mengatur izin `775` (`rwxrwxr-x`) sekaligus mengaktifkan bit `setgid` (`2`) agar berkas/folder baru mewarisi grup `tim-web`.
* `su -s /bin/bash dev-shan -c 'id; touch /srv/lab-projek-web/src/uji-dev-shan.txt; ls -la /srv/lab-projek-web/src'`: menjalankan perintah sebagai `dev-shan` untuk memastikan keanggotaan `tim-web`, keberhasilan pembuatan berkas, dan pewarisan grup `tim-web`.
* `su -s /bin/bash nobody -c 'id; ls /srv/lab-projek-web/src; touch /srv/lab-projek-web/src/uji-nobody.txt'`: menguji batas akses pengguna di luar grup (`nobody`)—membaca isi direktori berhasil, tetapi membuat berkas ditolak (`Permission denied`).
* `rm -f /srv/lab-projek-web/src/uji-dev-shan.txt`: menghapus berkas uji setelah verifikasi agar direktori kembali bersih.

## Satu keputusan teknis
Saya memilih menguji batas akses grup di `/srv/lab-projek-web/src` (dengan `setgid` `2775` dan grup `tim-web`) alih-alih melonggarkan izin `/root`, karena isolasi direktori `root` harus tetap terjaga sambil tetap dapat membuktikan perbedaan hasil nyata antara `dev-shan` (berhasil + grup `tim-web`) dan `nobody` (`Permission denied` saat menulis).
