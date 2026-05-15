# Product Requirements Document (PRD)

## 1. Ringkasan Produk

Salon Kucing adalah aplikasi manajemen layanan grooming dan perawatan kucing yang membantu pelanggan melakukan pemesanan layanan, melihat jadwal, memilih paket perawatan, dan memantau status booking. Untuk pihak salon, aplikasi ini membantu mengelola jadwal, pelanggan, layanan, pembayaran, dan riwayat perawatan.

## 2. Tujuan Produk

- Mempermudah pelanggan memesan layanan salon kucing tanpa harus datang langsung atau menghubungi admin secara manual.
- Mengurangi benturan jadwal antar pelanggan dan groomer.
- Membantu admin salon mengelola booking, layanan, data pelanggan, dan status pembayaran dalam satu tempat.
- Menyediakan riwayat layanan agar pelanggan dan admin dapat melihat catatan perawatan kucing secara rapi.

## 3. Target Pengguna

- Pelanggan pemilik kucing yang ingin memesan layanan grooming atau perawatan.
- Admin salon yang mengatur jadwal, layanan, pelanggan, dan transaksi.
- Groomer yang membutuhkan daftar jadwal dan detail layanan yang harus dikerjakan.

## 4. Masalah Yang Diselesaikan

- Pemesanan manual melalui chat rawan tertumpuk, terlupa, atau salah jadwal.
- Pelanggan sulit mengetahui paket layanan, harga, dan slot kosong.
- Admin membutuhkan rekap booking dan pembayaran yang mudah dilacak.
- Riwayat perawatan kucing sering tidak terdokumentasi dengan baik.

## 5. Ruang Lingkup MVP

### 5.1 Fitur Pelanggan

- Registrasi dan login pelanggan.
- Melihat daftar layanan salon kucing.
- Melihat detail layanan, estimasi durasi, dan harga.
- Membuat booking berdasarkan tanggal dan jam tersedia.
- Mengisi data kucing, seperti nama, umur, ras, berat, dan catatan khusus.
- Melihat status booking: menunggu konfirmasi, dikonfirmasi, diproses, selesai, atau dibatalkan.
- Melihat riwayat booking dan layanan.

### 5.2 Fitur Admin

- Login admin.
- Mengelola daftar layanan, harga, durasi, dan deskripsi.
- Melihat daftar booking masuk.
- Mengubah status booking.
- Mengatur ketersediaan jadwal.
- Melihat data pelanggan dan data kucing.
- Mencatat pembayaran dan status transaksi.

### 5.3 Fitur Groomer

- Melihat jadwal pekerjaan harian.
- Melihat detail kucing dan catatan khusus dari pelanggan.
- Mengubah status pekerjaan menjadi diproses atau selesai.

## 6. Di Luar Ruang Lingkup MVP

- Integrasi payment gateway otomatis.
- Sistem membership atau loyalty points.
- Marketplace produk makanan dan aksesori kucing.
- Chat real-time antara pelanggan dan admin.
- Multi-cabang salon.
- Notifikasi WhatsApp otomatis.

## 7. Alur Pengguna Utama

### 7.1 Alur Booking Pelanggan

1. Pelanggan membuka aplikasi.
2. Pelanggan login atau registrasi.
3. Pelanggan memilih layanan.
4. Pelanggan memilih tanggal dan jam tersedia.
5. Pelanggan mengisi atau memilih data kucing.
6. Pelanggan mengirim booking.
7. Sistem menyimpan booking dengan status menunggu konfirmasi.
8. Admin mengonfirmasi booking.
9. Pelanggan melihat perubahan status booking.

### 7.2 Alur Pengelolaan Booking Admin

1. Admin login ke dashboard.
2. Admin melihat daftar booking masuk.
3. Admin memeriksa detail pelanggan, kucing, layanan, dan jadwal.
4. Admin mengonfirmasi, menjadwalkan ulang, atau membatalkan booking.
5. Admin memperbarui status layanan hingga selesai.
6. Admin mencatat pembayaran.

## 8. Kebutuhan Fungsional

| ID | Kebutuhan | Prioritas |
| --- | --- | --- |
| FR-001 | Sistem menyediakan registrasi dan login pelanggan. | Must Have |
| FR-002 | Sistem menyediakan login admin. | Must Have |
| FR-003 | Pelanggan dapat melihat daftar layanan. | Must Have |
| FR-004 | Pelanggan dapat membuat booking. | Must Have |
| FR-005 | Pelanggan dapat menambahkan data kucing. | Must Have |
| FR-006 | Admin dapat melihat dan mengubah status booking. | Must Have |
| FR-007 | Admin dapat mengelola layanan dan harga. | Must Have |
| FR-008 | Admin dapat mengatur jadwal tersedia. | Should Have |
| FR-009 | Groomer dapat melihat jadwal pekerjaan. | Should Have |
| FR-010 | Sistem menyimpan riwayat booking pelanggan. | Must Have |
| FR-011 | Admin dapat mencatat status pembayaran. | Should Have |
| FR-012 | Pelanggan dapat membatalkan booking sebelum dikonfirmasi. | Could Have |

## 9. Kebutuhan Non-Fungsional

- Aplikasi mudah digunakan di perangkat mobile dan desktop.
- Waktu muat halaman utama maksimal 3 detik pada koneksi normal.
- Data pengguna dan transaksi tidak boleh dapat diakses oleh pengguna lain tanpa izin.
- Validasi input harus tersedia pada form penting seperti login, booking, dan data kucing.
- Sistem harus menampilkan pesan error yang jelas ketika booking gagal atau jadwal tidak tersedia.
- Desain antarmuka harus sederhana, bersih, dan mudah dipahami oleh pelanggan umum.

## 10. Role Dan Hak Akses

| Role | Hak Akses |
| --- | --- |
| Pelanggan | Melihat layanan, membuat booking, mengelola data kucing, melihat riwayat booking. |
| Admin | Mengelola layanan, jadwal, booking, pelanggan, pembayaran, dan status layanan. |
| Groomer | Melihat jadwal pekerjaan dan memperbarui status pengerjaan layanan. |

## 11. Data Utama

### 11.1 User

- ID user
- Nama
- Email
- Nomor telepon
- Password terenkripsi
- Role

### 11.2 Kucing

- ID kucing
- ID pemilik
- Nama kucing
- Ras
- Umur
- Berat
- Catatan kesehatan atau perilaku

### 11.3 Layanan

- ID layanan
- Nama layanan
- Deskripsi
- Harga
- Estimasi durasi
- Status aktif

### 11.4 Booking

- ID booking
- ID pelanggan
- ID kucing
- ID layanan
- Tanggal
- Jam
- Status booking
- Catatan pelanggan
- Total harga
- Status pembayaran

## 12. Status Booking

- Menunggu konfirmasi
- Dikonfirmasi
- Diproses
- Selesai
- Dibatalkan

## 13. Kriteria Keberhasilan

- Pelanggan dapat membuat booking tanpa bantuan admin.
- Admin dapat melihat dan mengelola seluruh booking dari dashboard.
- Tidak ada slot jadwal ganda untuk waktu dan layanan yang sama.
- Riwayat booking pelanggan tersimpan dan dapat dilihat kembali.
- Status booking selalu dapat dipantau oleh pelanggan dan admin.

## 14. Risiko Dan Mitigasi

| Risiko | Dampak | Mitigasi |
| --- | --- | --- |
| Jadwal bentrok | Pengalaman pelanggan buruk | Terapkan validasi slot sebelum booking disimpan. |
| Data pelanggan tidak aman | Risiko privasi | Gunakan autentikasi, otorisasi role, dan password hashing. |
| Admin lupa memperbarui status | Pelanggan tidak mendapat kepastian | Sediakan dashboard status yang mudah dipantau. |
| Input data kucing tidak lengkap | Groomer kekurangan informasi | Tandai field penting sebagai wajib diisi. |

## 15. Metrik Produk

- Jumlah booking berhasil per minggu.
- Persentase booking yang dikonfirmasi admin.
- Persentase booking yang dibatalkan.
- Rata-rata waktu admin mengonfirmasi booking.
- Jumlah pelanggan yang melakukan booking ulang.

## 16. Milestone Pengembangan

### Milestone 1: Fondasi Aplikasi

- Setup proyek.
- Struktur database dasar.
- Autentikasi pelanggan dan admin.
- Layout utama aplikasi.

### Milestone 2: Layanan Dan Booking

- CRUD layanan.
- Form data kucing.
- Form booking.
- Validasi jadwal tersedia.

### Milestone 3: Dashboard Admin

- Daftar booking.
- Detail booking.
- Update status booking.
- Manajemen jadwal dan pembayaran.

### Milestone 4: Groomer Dan Riwayat

- Tampilan jadwal groomer.
- Update status pengerjaan.
- Riwayat booking pelanggan.
- Finalisasi alur MVP.

## 17. Acceptance Criteria MVP

- Pengguna baru dapat mendaftar dan login sebagai pelanggan.
- Pelanggan dapat memilih layanan dan membuat booking dengan data kucing.
- Admin dapat login dan melihat booking yang baru dibuat.
- Admin dapat mengubah status booking.
- Pelanggan dapat melihat status dan riwayat booking.
- Admin dapat menambah, mengubah, dan menonaktifkan layanan.
- Sistem mencegah booking pada slot jadwal yang tidak tersedia.

