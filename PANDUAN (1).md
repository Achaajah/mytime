# Panduan MY TIME: Supabase + Vercel

Isi folder: `index.html` (websitenya), `schema.sql` (tabel database), `PANDUAN.md` (ini).

## 1. Buat database di Supabase
1. Masuk ke supabase.com, klik **New project**. Beri nama `mytime`, buat password database, pilih region **Southeast Asia (Singapore)**.
2. Tunggu project selesai dibuat, lalu buka **SQL Editor** > **New query**.
3. Buka `schema.sql`, salin semua isinya, tempel, lalu klik **Run**. Ini membuat tabel dan aturan keamanan. Semua tabel mulai kosong.

## 2. Buat akun Rie (satu-satunya yang bisa edit)
1. Buka **Authentication** > **Users** > **Add user** > **Create new user**.
2. Isi email dan password Rie, lalu centang **Auto Confirm User**.
3. Setelah akun jadi, buka **Authentication** > **Sign In / Providers** dan **matikan** opsi *Allow new users to sign up*. Dengan begini tidak ada orang lain yang bisa membuat akun.

## 3. Sambungkan ke website
1. Buka **Project Settings** > **API**.
2. Salin **Project URL** dan **anon public key**.
3. Buka `index.html`, cari bagian `ISI DUA BARIS INI`, lalu ganti `ISI_PROJECT_URL` dan `ISI_ANON_KEY`.

Anon key memang boleh terlihat publik. Yang menjaga data adalah aturan keamanan di `schema.sql`: semua orang hanya bisa **melihat**, hanya akun yang login (Rie) yang bisa **mengubah**. Jangan pernah memakai key `service_role` di file ini.

## 4. Deploy ke Vercel
1. Buat repository GitHub baru, lalu unggah `index.html` ke sana.
2. Di vercel.com, klik **Add New** > **Project**, pilih repository tadi, lalu **Deploy**. Tidak ada pengaturan lain yang perlu diubah.
3. Setelah selesai, kamu dapat link seperti `namaproject.vercel.app`. Link itulah yang dibagikan ke orang terdekat Rie.

## 5. Cara pakai
- **Pengunjung:** buka link, bisa melihat semuanya, tidak bisa mengubah.
- **Rie:** klik **Masuk (Rie)**, login, lalu pilih **Mode Edit** untuk menambah, mengubah, menghapus tugas dan agenda, mengganti status, mengelola daftar habit, dan mencentang habit.

## Kalau ada masalah
- Muncul "Data belum bisa dimuat": URL atau key salah, atau `schema.sql` belum dijalankan.
- Gagal menyimpan padahal sudah login: pastikan bagian `grant` di `schema.sql` ikut dijalankan. Selain itu, pastikan semua bagian `schema.sql` terjalankan sampai selesai, termasuk bagian `create policy`.
