# C6 — Menjelaskan Alasan Pemilihan Konfigurasi Hak Akses

Pada lab Debian 12, saya menerapkan kepemilikan `root:tim-web` dan mode `2775` (`drwxrwsr-x` dengan `setgid`) pada `/srv/lab-projek-web` dan `/srv/lab-projek-web/src` agar `dev-shan` (anggota grup sekunder `tim-web` GID `1001`) dapat menulis berkas yang otomatis mewarisi grup tim, sedangkan pengguna luar seperti `nobody` hanya bisa membaca tanpa hak tulis. Saya memilih konfigurasi ini alih-alih `chmod 777` atau kepemilikan tunggal `dev-shan` agar keamanan tetap terjaga sekaligus mendukung kolaborasi antaranggota `tim-web`. Hal ini terverifikasi langsung dari keluaran `ls -ld`, `id dev-shan`, dan `getent group tim-web` pada sistem saya.

## Yang saya bangun/amati
Pada lab Debian 12, saya menerapkan dan meninjau konfigurasi hak akses untuk kebutuhan kolaborasi proyek web di direktori `/srv/lab-projek-web` dan subdirektori `/srv/lab-projek-web/src`. Kebutuhan utamanya adalah memisahkan peran antara `dev-shan` (UID/GID `1002`, anggota grup sekunder `tim-web` GID `1001`) yang perlu menulis/mengubah berkas proyek, dan pengguna di luar tim (`nobody`) yang hanya boleh membaca tanpa hak tulis.

Konfigurasi yang aktif di sistem adalah kepemilikan `root:tim-web` dengan mode `2775` (`drwxrwsr-x`). Unsur khusus dari keluaran kasus saya yang membedakannya dari contoh umum adalah keberadaan bit `setgid` (`s`) pada grup `tim-web` di kedua direktori tersebut, serta hasil `getent group tim-web` (`tim-web:x:1001:dev-shan`) yang memastikan hanya `dev-shan` yang terdaftar sebagai anggota grup kolaborasi.

## Cara kerjanya
1. **Verifikasi izin dan kepemilikan direktori kolaborasi**
   ```text
   root@zahratjkt2:~# ls -ld /srv/lab-projek-web /srv/lab-projek-web/src
   drwxrwsr-x 3 root tim-web 4096 Dec 30 00:14 /srv/lab-projek-web
   drwxrwsr-x 2 root tim-web 4096 Dec 30 00:22 /srv/lab-projek-web/src
   ```
   - `root` dipertahankan sebagai pemilik agar struktur direktori tidak sembarangan diubah oleh akun non-root.
   - `tim-web` (`rws`) memberi hak baca, tulis, lintas, serta pewarisan grup (`setgid`) untuk berkas/folder baru di dalamnya.
   - `others` (`r-x`) membatasi pihak luar hanya pada akses baca dan lintas tanpa izin tulis.
   ![Verifikasi izin direktori kolaborasi](./image./1.%20uji%20akses.png)

2. **Verifikasi keanggotaan pengguna pada grup `tim-web`**
   ```text
   root@zahratjkt2:~# id dev-shan; getent group tim-web
   uid=1002(dev-shan) gid=1002(dev-shan) groups=1002(dev-shan),100(users),1001(tim-web)
   tim-web:x:1001:dev-shan
   ```
   ![Verifikasi id dev-shan dan grup tim-web](./image./2.%20uji%20sebagai%20dev%20shan.png)

## Satu keputusan teknis
Saya memilih mempertahankan `root:tim-web` dengan mode `2775` (`setgid`) alih-alih `chmod 777` atau memindahkan pemilik direktori ke `dev-shan`, karena `777` membuka akses tulis ke semua pengguna sistem (termasuk `nobody`), sedangkan kepemilikan tunggal menyulitkan kolaborasi jika ada anggota `tim-web` lain di kemudian hari. Konsistensi keputusan ini terbukti dari output `drwxrwsr-x` milik `root tim-web` pada kedua direktori dan keanggotaan `dev-shan` pada `tim-web:x:1001:dev-shan`.
