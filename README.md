# CHILL Movie App - Backend REST API (Mission Intermediate Backend 2)

> Server REST API berbasis **Node.js**, **Express.js**, dan **MySQL** yang mengelola katalog konten (Film & Series) serta operasi DML (SELECT, INSERT, UPDATE, DELETE) pada tabel `contents`.

---

## 📋 Daftar Isi

- [Fitur Utama](#-fitur-utama-key-features)
- [Struktur Direktori](#-struktur-direktori-proyek)
- [Teknologi & Dependensi](#-teknologi--dependensi-stack)
- [Skema Database](#-skema-database)
- [Panduan Instalasi & Menjalankan](#-panduan-instalisasi--cara-menjalankan-getting-started)
- [Dokumentasi API](#-dokumentasi-endpoint-rest-api-api-reference)
- [Status Kode HTTP](#-status-kode-http-response)
- [Format Response JSON](#-format-response-json)

---

## ✨ Fitur Utama (Key Features)

- **Modular MVC Architecture** — Pemisahan jelas antara *Services* (DML Query SQL), *Controllers* (HTTP handling), dan *Routes* (endpoint mapping).
- **CRUD Operations Lengkap** — SELECT, INSERT, UPDATE, DELETE pada tabel `contents`.
- **Filter by Type** — Endpoint mendukung query parameter `?type=movie` / `?type=series`.
- **Dynamic Field Updates (PATCH)** — Hanya field yang dikirim pada payload yang diperbarui.
- **Dynamic Insert** — INSERT hanya menyertakan field yang dikirim, sehingga default database (mis. `is_premium DEFAULT 0`) berlaku untuk field yang dihilangkan — aman dari *null constraint* SQL.
- **Standardized JSON Response** — Format response konsisten: `success`, `message`, `data`.
- **Connection Pooling** — Menggunakan `mysql2/promise` pool untuk efisiensi koneksi database.
- **Auto Test Koneksi** — Verifikasi koneksi MySQL otomatis saat server start.

---

## 📁 Struktur Direktori Proyek

```
chill-movie-backend/
├── .env
├── package.json
├── package-lock.json
├── .gitignore
└── src/
    ├── app.js                          # Entry point Express server
    ├── config/
    │   └── db.js                       # MySQL connection pool & testConnection
    ├── controllers/
    │   └── contentController.js        # HTTP request/response handlers
    ├── routes/
    │   └── contentRoutes.js            # Route definitions untuk /api/contents
    └── services/
        └── contentService.js           # DML query SQL (SELECT/INSERT/UPDATE/DELETE)
```

---

## 🛠 Teknologi & Dependensi (Stack)

| Kategori | Teknologi | Versi |
|----------|-----------|-------|
| **Runtime** | Node.js | >= 18 |
| **Framework** | Express.js | v5.x |
| **Database** | MySQL (via `mysql2/promise`) | mysql2 v3.x |
| **Environment** | dotenv | v18.x |
| **CORS** | cors | v2.x |
| **Body Parser** | body-parser | v2.x |
| **Dev Tool** | nodemon | v3.x |

### Dependensi (`package.json`)

```json
{
  "dependencies": {
    "body-parser": "^2.4.0",
    "cors": "^2.8.6",
    "dotenv": "^18.0.10",
    "express": "^5.3.0",
    "mysql2": "^3.26.1"
  },
  "devDependencies": {
    "nodemon": "^3.1.14"
  }
}
```

---

## 🗄 Skema Database

### Tabel: `contents`

| Field | Type | Null | Key | Default | Keterangan |
|-------|------|------|-----|---------|------------|
| `id` | bigint | NO | PRI | auto_increment | Primary key |
| `title` | varchar(255) | NO | | NULL | Judul konten (wajib) |
| `type` | enum('movie','series') | NO | | movie | Tipe konten (wajib) |
| `synopsis` | text | YES | | NULL | Sinopsis/plot |
| `poster_url` | varchar(500) | YES | | NULL | URL poster |
| `banner_url` | varchar(500) | YES | | NULL | URL banner |
| `duration_minutes` | int | YES | | NULL | Durasi (menit) — untuk movie |
| `total_episodes` | int | YES | | NULL | Total episode — untuk series |
| `release_year` | int | YES | | NULL | Tahun rilis |
| `age_rating` | varchar(10) | YES | | SU | Rating usia (mis. `SU`, `13+`, `18+`) |
| `is_premium` | tinyint(1) | NO | | 0 | Flag konten premium |
| `is_top10` | tinyint(1) | NO | | 0 | Flag masuk Top 10 |
| `is_new_release` | tinyint(1) | NO | | 0 | Flag rilis baru |
| `created_at` | timestamp | YES | | CURRENT_TIMESTAMP | Waktu dibuat |
| `updated_at` | timestamp | YES | | CURRENT_TIMESTAMP | Waktu update (auto) |

### Contoh DDL (Referensi)

```sql
CREATE DATABASE IF NOT EXISTS db_chill_movie;
USE db_chill_movie;

CREATE TABLE IF NOT EXISTS contents (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  type ENUM('movie','series') NOT NULL DEFAULT 'movie',
  synopsis TEXT,
  poster_url VARCHAR(500),
  banner_url VARCHAR(500),
  duration_minutes INT,
  total_episodes INT,
  release_year INT,
  age_rating VARCHAR(10) DEFAULT 'SU',
  is_premium TINYINT(1) NOT NULL DEFAULT 0,
  is_top10 TINYINT(1) NOT NULL DEFAULT 0,
  is_new_release TINYINT(1) NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

---

## 🚀 Panduan Instalasi & Cara Menjalankan (Getting Started)

### A. Prasyarat (Prerequisites)

- **Node.js** >= 18.x — [Download di nodejs.org](https://nodejs.org)
- **MySQL** — via XAMPP / Laragon / MySQL Service lokal
- **Postman** (atau tool API client lain) — untuk testing endpoint

### B. Langkah Instalasi

1. **Clone / Masuk ke direktori proyek:**
   ```bash
   cd chill-movie-backend
   ```

2. **Install dependensi:**
   ```bash
   npm install
   ```

3. **Import Database:**
   Jalankan skrip DDL SQL `db_chill_movie.sql` di MySQL / phpMyAdmin untuk membuat database `db_chill_movie` dan tabel `contents`.

4. **Konfigurasi Environment (`.env`):**
   Buat file `.env` di root folder dengan konfigurasi berikut:
   ```env
   PORT=5000
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=
   DB_NAME=db_chill_movie
   DB_PORT=3306
   ```

5. **Jalankan Server:**
   ```bash
   # Mode Development (auto-reload via nodemon)
   npm run dev

   # Mode Production
   npm start
   ```

   Server akan berjalan di `http://localhost:5000` dan otomatis menguji koneksi MySQL saat start.

---

## 📡 Dokumentasi Endpoint REST API (API Reference)

Base URL: `http://localhost:5000/api/contents`

### Ringkasan Endpoint

| Method | Endpoint | Deskripsi | Status Sukses |
|--------|----------|-----------|---------------|
| GET | `/api/contents` | Ambil semua konten | 200 OK |
| GET | `/api/contents?type=movie` | Filter konten by type | 200 OK |
| GET | `/api/contents/:id` | Ambil detail konten by ID | 200 OK / 404 |
| POST | `/api/contents` | Tambah konten baru | 201 Created / 400 |
| PATCH | `/api/contents/:id` | Update parsial konten by ID | 200 OK / 404 |
| DELETE | `/api/contents/:id` | Hapus konten by ID | 200 OK / 404 |

---

### 1. GET `/api/contents`

Mengambil semua data konten, diurutkan berdasarkan `created_at` DESC (terbaru di atas).

**Query Parameters (opsional):**

| Parameter | Tipe | Keterangan |
|-----------|------|------------|
| `type` | string | Filter `movie` atau `series` |

**Contoh Request:**
```bash
curl http://localhost:5000/api/contents
curl "http://localhost:5000/api/contents?type=movie"
curl "http://localhost:5000/api/contents?type=series"
```

**Response 200 OK:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "title": "Clayface",
      "type": "movie",
      "synopsis": "Kisah asal-usul salah satu musuh paling tragis dari Gotham City.",
      "poster_url": "https://image.tmdb.org/t/p/w500/clayface_poster.jpg",
      "banner_url": "https://image.tmdb.org/t/p/w1280/clayface_banner.jpg",
      "duration_minutes": 135,
      "total_episodes": null,
      "release_year": 2025,
      "age_rating": "18+",
      "is_premium": 0,
      "is_top10": 1,
      "is_new_release": 1,
      "created_at": "2026-12-07T07:14:25.000Z",
      "updated_at": "2026-12-07T07:14:25.000Z"
    }
  ]
}
```

---

### 2. GET `/api/contents/:id`

Mengambil detail satu konten berdasarkan ID.

**Contoh Request:**
```bash
curl http://localhost:5000/api/contents/1
```

**Response 200 OK:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "title": "Clayface",
    "type": "movie",
    "synopsis": "Kisah asal-usul salah satu musuh paling tragis dari Gotham City.",
    "poster_url": "https://image.tmdb.org/t/p/w500/clayface_poster.jpg",
    "banner_url": "https://image.tmdb.org/t/p/w1280/clayface_banner.jpg",
    "duration_minutes": 135,
    "total_episodes": null,
    "release_year": 2025,
    "age_rating": "18+",
    "is_premium": 0,
    "is_top10": 1,
    "is_new_release": 1,
    "created_at": "2026-12-07T07:14:25.000Z",
    "updated_at": "2026-12-07T07:14:25.000Z"
  }
}
```

**Response 404 Not Found:**
```json
{
  "success": false,
  "message": "Content not found"
}
```

---

### 3. POST `/api/contents`

Menambahkan konten baru. **Wajib** mengirim `title` dan `type`.

**Body Payload (JSON):**

| Field | Tipe | Wajib | Keterangan |
|-------|------|-------|------------|
| `title` | string | ✅ Ya | Judul konten |
| `type` | string | ✅ Ya | `movie` atau `series` |
| `synopsis` | string | Tidak | Sinopsis/plot |
| `poster_url` | string | Tidak | URL poster |
| `banner_url` | string | Tidak | URL banner |
| `duration_minutes` | number | Tidak | Durasi menit (movie) |
| `total_episodes` | number | Tidak | Total episode (series) |
| `release_year` | number | Tidak | Tahun rilis |
| `age_rating` | string | Tidak | Rating usia |
| `is_premium` | boolean/number | Tidak | Default `0` |
| `is_top10` | boolean/number | Tidak | Default `0` |
| `is_new_release` | boolean/number | Tidak | Default `0` |

**Contoh Request:**
```bash
curl -X POST http://localhost:5000/api/contents \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Avatar: Aang Legend",
    "type": "series",
    "synopsis": "Perjalanan pengendali udara terakhir dalam mengembalikan keseimbangan dunia.",
    "poster_url": "https://image.tmdb.org/t/p/w500/avatar_poster.jpg",
    "banner_url": "https://image.tmdb.org/t/p/w1280/avatar_banner.jpg",
    "total_episodes": 16,
    "release_year": 2024,
    "age_rating": "13+",
    "is_premium": 0,
    "is_top10": 1,
    "is_new_release": 1
  }'
```

**Response 201 Created:**
```json
{
  "success": true,
  "message": "Content created",
  "data": {
    "id": 6
  }
}
```

**Response 400 Bad Request (validasi gagal):**
```json
{
  "success": false,
  "message": "title and type are required"
}
```

---

### 4. PATCH `/api/contents/:id`

Update parsial konten berdasarkan ID. Hanya field yang dikirim pada body yang diperbarui (dynamic update).

**Body Payload (JSON):**
Hanya field yang ingin diubah. Contoh:
```json
{
  "synopsis": "Sinopsis yang diperbarui",
  "is_premium": 1
}
```

**Contoh Request:**
```bash
curl -X PATCH http://localhost:5000/api/contents/6 \
  -H "Content-Type: application/json" \
  -d '{
    "synopsis": "Sinopsis yang diperbarui",
    "is_premium": 1
  }'
```

**Response 200 OK:**
```json
{
  "success": true,
  "message": "Content updated"
}
```

**Response 400 Bad Request (tidak ada field valid):**
```json
{
  "success": false,
  "message": "No valid fields to update"
}
```

**Response 404 Not Found:**
```json
{
  "success": false,
  "message": "Content not found"
}
```

---

### 5. DELETE `/api/contents/:id`

Menghapus konten berdasarkan ID.

**Contoh Request:**
```bash
curl -X DELETE http://localhost:5000/api/contents/6
```

**Response 200 OK:**
```json
{
  "success": true,
  "message": "Content deleted"
}
```

**Response 404 Not Found:**
```json
{
  "success": false,
  "message": "Content not found"
}
```

---

## 📊 Status Kode HTTP Response

| Status | Arti | Kapan Terjadi |
|--------|------|---------------|
| **200 OK** | Permintaan berhasil dieksekusi | GET, PATCH, DELETE sukses |
| **201 Created** | Data konten baru berhasil ditambahkan | POST sukses |
| **400 Bad Request** | Parameter wajib tidak diisi / tidak ada field valid | POST tanpa `title`/`type`, PATCH tanpa field valid |
| **404 Not Found** | Konten dengan ID yang dicari tidak ditemukan | GET/PATCH/DELETE dengan ID tidak ada |
| **500 Internal Server Error** | Kesalahan server internal / koneksi database | Error tak terduga di server |

---

## 📨 Format Response JSON

Semua endpoint mengembalikan response JSON dengan format standar:

### Sukses
```json
{
  "success": true,
  "message": "...",
  "data": { ... }
}
```

### Gagal (Client Error)
```json
{
  "success": false,
  "message": "..."
}
```

### Error (Server Error)
```json
{
  "success": false,
  "message": "Internal server error"
}
```

---

## 📝 Catatan Teknis

- **Dynamic Insert & Update** — Service layer hanya menyertakan field yang dikirim pada payload, sehingga default database (mis. `is_premium DEFAULT 0`, `age_rating DEFAULT 'SU'`) berlaku untuk field yang dihilangkan. Ini mencegah error `Column cannot be null` pada kolom `NOT NULL`.
- **Connection Pool** — Menggunakan `mysql2/promise` pool dengan `connectionLimit: 10` untuk efisiensi koneksi.
- **Auto Test Koneksi** — Fungsi `testConnection()` dipanggil otomatis saat server start untuk memverifikasi koneksi MySQL.
- **CORS** — Middleware `cors()` diaktifkan untuk mengizinkan request dari frontend (mis. React/Vue).
- **Body Parsing** — `express.json()` dan `express.urlencoded({ extended: true })` untuk parsing body request.

---

## 👤 Author

**Zidni Y. Fakhruddin** — Mission Intermediate Backend 2

---

## 📄 License

ISC
