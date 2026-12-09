# CHILL Movie App - REST API

> Server REST API berbasis **Node.js**, **Express.js**, dan **MySQL** untuk platform streaming film & series. Mendukung autentikasi pengguna dengan verifikasi email, proteksi endpoint berbasis JWT, unggah gambar poster, serta katalog media dengan _advanced query parameters_ (filter, search, sort).

---

## 📋 Daftar Isi

- [Fitur Utama](#-fitur-utama-key-features)
- [Struktur Direktori](#-struktur-direktori-proyek)
- [Teknologi & Dependensi](#-teknologi--dependensi-stack)
- [Konfigurasi Environment Variable](#-konfigurasi-environment-variable-env)
- [Panduan Instalasi & Menjalankan](#-panduan-instalisasi--menjalankan-aplikasi-getting-started)
- [Dokumentasi Endpoint API](#-dokumentasi-endpoint-api-api-reference)
- [Format Response JSON](#-format-response-json)

---

## ✨ Fitur Utama (Key Features)

- **Autentikasi Pengguna** — Register, verifikasi email via Nodemailer/Mailtrap, dan login yang mengembalikan JWT Bearer token.
- **Keamanan & Middleware** — Password di-hash dengan `bcrypt` (salt rounds 10), proteksi endpoint mutasi konten via JWT middleware (`Authorization: Bearer <token>`).
- **Unggah Berkas Gambar** — Endpoint `POST /api/upload` menggunakan Multer `diskStorage` ke folder `/uploads`, dengan filter format `jpeg`/`png`/`webp`, batas ukuran 5MB, dan penanganan `MulterError` yang aman (return `400`, bukan crash `500`).
- **Advanced Query Params** — `GET /api/contents` mendukung filter `type` & `is_premium`, pencarian `search`/`q` berbasis SQL `LIKE` dengan escaping wildcard (`%`, `_`), serta pengurutan dinamis `sortBy` & `order` dengan _whitelisting_ ketat kolom.
- **Keamanan Token** — JWT middleware membedakan token kedaluwarsa (`401 Token Expired`) dan token invalid (`403`).
- **Response Helper (DRY)** — Seluruh response API distandardisasi lewat `src/utils/responseHelper.js` (`success`/`fail`/`error`).
- **Handling Error** — Global error-handling middleware dan 404 handler untuk route yang tidak ditemukan.
- **Connection Pooling** — `mysql2/promise` pool untuk efisiensi koneksi database + auto test koneksi saat server start.

---

## 📁 Struktur Direktori Proyek

```
chill-movie-backend/
├── .env                        # Environment variables (di-gitignore)
├── .gitignore
├── package.json                # Dependencies & npm scripts
├── README.md
├── database/
│   └── db_chill_movie.sql      # Skema & seed data database (DDL + DML)
├── uploads/                    # Folder penyimpanan file gambar hasil upload
└── src/
    ├── app.js                  # Entry point Express: middleware, routes, 404 & error handler
    ├── config/
    │   └── db.js               # Konfigurasi & pool koneksi MySQL (mysql2/promise)
    ├── controllers/
    │   ├── authController.js   # Logic register, verifikasi email, login
    │   ├── contentController.js# Logic CRUD konten film/series
    │   └── uploadController.js # Logic response upload gambar
    ├── middlewares/
    │   ├── authMiddleware.js   # verifyToken — validasi JWT Bearer token
    │   └── uploadMiddleware.js # Konfigurasi Multer (storage, filter, limits)
    ├── routes/
    │   ├── authRoutes.js       # /api/auth/*
    │   ├── contentRoutes.js    # /api/contents/*
    │   └── uploadRoutes.js     # /api/upload (dengan handler MulterError)
    ├── services/
    │   ├── contentService.js   # Query SQL dinamis (filter/search/sort) tabel contents
    │   ├── mailService.js      # Pengiriman email verifikasi via Nodemailer
    │   └── userService.js      # Query helper tabel users
    └── utils/
        └── responseHelper.js   # Helper response JSON terstandar (success/fail/error)
```

| Path                          | Penjelasan                                                                           |
| ----------------------------- | ------------------------------------------------------------------------------------ |
| `src/app.js`                  | Setup Express, CORS, static `/uploads`, mounting routers, 404 & global error handler |
| `src/config/db.js`            | Membuat `mysql2/promise` connection pool dari `.env` + `testConnection()`            |
| `src/services/`               | Layer akses database — semua query SQL berada di sini                                |
| `src/controllers/`            | Menangani request/response HTTP, validasi input, status code                         |
| `src/middlewares/`            | `verifyToken` (JWT) dan konfigurasi Multer upload                                    |
| `src/utils/responseHelper.js` | Helper format response JSON konsisten untuk semua controller                         |
| `database/db_chill_movie.sql` | Import sekali untuk membuat seluruh tabel & data seed                                |

---

## 🛠 Teknologi & Dependensi (Stack)

| Kategori    | Teknologi                                                                      |
| ----------- | ------------------------------------------------------------------------------ |
| Runtime     | Node.js                                                                        |
| Framework   | Express.js 5                                                                   |
| Database    | MySQL 8 + `mysql2/promise` (connection pooling)                                |
| Autentikasi | `jsonwebtoken` (JWT), `bcrypt` (password hashing), `uuid` (verification token) |
| Email       | `nodemailer` (SMTP Mailtrap/Gmail)                                             |
| Upload File | `multer` (diskStorage)                                                         |
| Lainnya     | `dotenv`, `cors`, `nodemon` (dev)                                              |

---

## 🔐 Konfigurasi Environment Variable (.env)

File `.env` di-gitignore. Buat file `.env` di root proyek dengan isi berikut:

```env
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=db_chill_movie
DB_PORT=3306

JWT_SECRET=chill_secret_jwt_key_2026_super_secure

SMTP_HOST=sandbox.smtp.mailtrap.io
SMTP_PORT=2525
SMTP_USER= <isi dengan username mailtrap>
SMTP_PASS= <isi dengan password mailtrap>

BASE_URL=http://localhost:5000
```

> **Catatan SMTP:** Untuk development, gunakan [Mailtrap](https://mailtrap.io) (sandbox) atau Gmail App Password. Kredensial placeholder pada `.env` default akan menyebabkan email gagal terkirim — namun registrasi tetap mengembalikan `201` dengan `token` verifikasi di response.

---

## 🚀 Panduan Instalasi & Menjalankan Aplikasi (Getting Started)

1. **Clone repositori**

   ```bash
   git clone <repository_url>
   cd chill-movie-backend
   ```

2. **Install dependensi**

   ```bash
   npm install
   ```

3. **Buat file `.env`** — salin template di atas dan sesuaikan kredensial database & SMTP.

4. **Import database** — import `database/db_chill_movie.sql` ke MySQL via phpMyAdmin atau CLI:

   ```bash
   mysql -u root -p < database/db_chill_movie.sql
   ```

5. **Jalankan server**

   ```bash
   npm run dev    # development (nodemon, auto-restart)
   npm start      # production
   ```

   Server berjalan di `http://localhost:5000`. Response root:

   ```json
   { "message": "Chill Movie Backend API is running" }
   ```

---

## 📡 Dokumentasi Endpoint API (API Reference)

### 🔐 Authentication — `/api/auth`

| Method | Endpoint                               | Auth | Deskripsi                                                                                                                                                                                   |
| ------ | -------------------------------------- | ---- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `POST` | `/api/auth/register`                   | —    | Registrasi user baru (`fullname`, `username`, `email`, `password`). Mengirim email verifikasi (graceful fallback jika SMTP gagal). Return `201`; `409` jika email/username sudah terdaftar. |
| `GET`  | `/api/auth/verifikasi-email?token=...` | —    | Verifikasi email via token (single-use). Return `200` jika valid, `400` jika token salah/kedaluwarsa.                                                                                       |
| `POST` | `/api/auth/login`                      | —    | Login (`email`, `password`). Return `200` + `token` JWT jika email terverifikasi; `401` kredensial salah; `403` belum verifikasi.                                                           |

### 🖼 Upload Media — `/api/upload`

| Method | Endpoint      | Auth | Deskripsi                                                                                                                                                   |
| ------ | ------------- | ---- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `POST` | `/api/upload` | —    | Upload gambar poster. Field form-data: `image` (jpeg/png/webp, maks 5MB). Return `201` + `file_url` & `file_path`; `400` jika bukan gambar / terlalu besar. |

### 🎬 Content Management — `/api/contents`

| Method   | Endpoint            | Auth      | Deskripsi                                                                                 |
| -------- | ------------------- | --------- | ----------------------------------------------------------------------------------------- |
| `GET`    | `/api/contents`     | —         | Ambil semua konten. Support query: `type`, `is_premium`, `search`/`q`, `sortBy`, `order`. |
| `GET`    | `/api/contents/:id` | —         | Ambil detail konten berdasarkan ID.                                                       |
| `POST`   | `/api/contents`     | ✅ Bearer | Tambah konten baru. Body: `title`, `type`, dll.                                           |
| `PATCH`  | `/api/contents/:id` | ✅ Bearer | Update konten (hanya field yang dikirim).                                                 |
| `DELETE` | `/api/contents/:id` | ✅ Bearer | Hapus konten.                                                                             |

> ✅ **Bearer Token** — Sertakan header `Authorization: Bearer <jwt_token>` yang diperoleh dari `POST /api/auth/login`.

### Contoh Penggunaan Query Params

```
GET /api/contents?type=movie&is_premium=1&search=avengers&sortBy=release_year&order=ASC
```

- `sortBy` whitelist: `title`, `release_year`, `created_at`, `duration_minutes` (default: `created_at`)
- `order`: `ASC` / `DESC` (default: `DESC`)
- `search`/`q`: wildcard SQL (`%`, `_`) di-escape otomatis agar pencarian literal

---

## 📦 Format Response JSON

Semua endpoint mengembalikan JSON dengan format konsisten:

**Sukses:**

```json
{ "status": "success", "message": "...", "data": {} }
```

**Gagal:**

```json
{ "status": "fail", "message": "..." }
```

**Error global:**

```json
{ "status": "error", "message": "..." }
```

### Status Code HTTP

| Code  | Penggunaan                                                                   |
| ----- | ---------------------------------------------------------------------------- |
| `200` | GET, PATCH, DELETE, verifikasi email, login sukses                           |
| `201` | Register, POST content, upload file                                          |
| `400` | Payload tidak valid, file bukan gambar/terlalu besar, token verifikasi salah |
| `401` | Token tidak ada / expired                                                    |
| `403` | Token invalid, email belum terverifikasi                                     |
| `404` | Route tidak ditemukan, ID konten tidak ada                                   |
| `409` | Email atau username sudah terdaftar                                          |
| `500` | Error server/database internal                                               |

---

## 👤 Author

Zidniy Farih Al Kausar - HSBC Fullstack Web Developer Batch 20
