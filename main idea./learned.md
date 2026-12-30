# Learned — Capaian Pembelajaran LINUX-02 (C1–C6)

Catatan ini merangkum inti capaian pembelajaran dari praktikum administrasi pengguna, grup, kepemilikan, izin akses, dan pengujian akses pada Debian GNU/Linux 12 (`root@zahratjkt2`) di repositori ini.

## Ringkasan Capaian per Kompetensi

| Kode | Fokus Capaian | Inti yang Dipahami & Diterapkan | Bukti / Jalur Utama |
| :--- | :--- | :--- | :--- |
| **C1** | Pembuatan user & grup | Membedakan akun kerja (`dev-shan`, UID/GID `1002`) dan grup kolaborasi (`tim-web`, GID `1001`) agar identitas sistem rapi dan terukur. | `useradd`, `groupadd`, `id` |
| **C2** | Keanggotaan grup | Menambahkan pengguna ke grup sekunder tanpa menimpa grup utama atau keanggotaan yang sudah ada (`users` `100`, `tim-web` `1001`). | `usermod -aG` |
| **C3** | Pembacaan izin `rwx` | Memahami arti `read`, `write`, dan `execute` untuk *user*, *group*, dan *others*—termasuk bahwa *execute* pada direktori berarti hak lintas (*traversal*). | `ls -l`, `stat`, `chmod` |
| **C4** | Perubahan *ownership* & *permission* | Menyelaraskan kepemilikan dan hak akses pohon proyek secara terukur (`root:tim-web`, mode simbolik `u=rwX,g=rwX,o=rX`, dan `setgid` `2775`). | `chown -R`, `chmod -R`, `chmod 2775` |
| **C5** | Pengujian akses lintas user | Membuktikan perbedaan hasil nyata antar-akun (`dev-shan` vs `nobody`) serta mengenali hambatan direktori induk tertutup seperti `/root` (`drwx------`). | `su -s /bin/bash`, `/srv/lab-projek-web/src` |
| **C6** | Justifikasi konfigurasi | Mengaitkan pilihan izin dengan kebutuhan peran (siapa yang boleh membaca vs mengubah) dan menolak jalan pintas berisiko seperti `chmod 777`. | `ls -ld`, `getent group tim-web` |

## Ide Utama yang Terhubung

1. **Identitas & batas grup lebih aman daripada izin longgar**
   Memakai grup sekunder `tim-web` untuk `dev-shan` menjaga batas kolaborasi tetap jelas tanpa membuka akses tulis ke seluruh pengguna sistem.
2. **Izin efektif selalu dipengaruhi jalur induk**
   Direktori proyek yang sudah benar pun tetap tidak bisa ditembus bila direktori induknya memblokir *traversal* (seperti `/root`). Karena itu pengujian kolaborasi dipindahkan ke `/srv/lab-projek-web/src` tanpa melonggarkan isolasi `root`.
3. **Pewarisan grup menjaga konsistensi tim**
   Bit `setgid` (`2775` -> `drwxrwsr-x`) memastikan berkas baru yang dibuat anggota tim otomatis mewarisi grup `tim-web`, sehingga kolaborasi tidak macet karena beda grup bawaan.
4. **Pembuktian harus berbasis keluaran aktual**
   Keputusan teknis baru kuat saat didukung bukti terukur: `groups=1002(dev-shan),100(users),1001(tim-web)`, berkas `uji-dev-shan.txt` bergrup `tim-web`, `ls` berhasil untuk `nobody`, dan `touch` ditolak (`Permission denied`) untuk `nobody`.

## Kebiasaan Kerja yang Dibawa dari Lab Ini
* Selalu cek kondisi awal (`ls -ld`, `id`, `getent`) sebelum mengubah *ownership* atau *mode*.
* Hindari `chmod -R 777` atau pemindahan *owner* sembarangan demi mengejar uji coba cepat.
* Bersihkan berkas uji sementara setelah verifikasi selesai (`rm -f`).
* Samarkan nama *host* atau data sensitif saat menyalin catatan ke formulir eksternal.
