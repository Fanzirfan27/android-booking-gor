# Backend API – Sistem Booking Lapangan GOR

Backend ini merupakan REST API yang dibangun menggunakan **Laravel** untuk mendukung aplikasi **Sistem Booking Lapangan GOR**. API ini digunakan oleh aplikasi Android (Kotlin) sebagai frontend.

---

## Deskripsi Proyek

Backend bertugas untuk mengelola:

* Autentikasi pengguna
* Data lapangan
* Harga lapangan berdasarkan waktu (siang / malam)
* Proses booking lapangan
* Approval booking oleh admin

API dirancang menggunakan konsep **RESTful API** dan dapat dikembangkan lebih lanjut.

---

## Tech Stack

* **Framework** : Laravel
* **Bahasa** : PHP
* **Database** : MySQL
* **Auth** : Laravel Auth / Token-based (opsional)
* **Arsitektur** : MVC + REST API

---

## Struktur Folder Penting

```
app/
 ├── Http/Controllers   # Controller API
 ├── Models             # Model database
routes/
 ├── api.php             # Endpoint API
config/
database/
 ├── migrations          # Struktur tabel
 ├── seeders             # Data awal (opsional)
```

---

##  Fitur Utama

### Autentikasi

* Register pengguna
* Login pengguna
* Role user (admin & user)

### Manajemen Lapangan (Admin)

* Tambah lapangan
* Edit lapangan
* Hapus lapangan
* Upload foto lapangan

### Manajemen Harga Lapangan

* Harga berbeda berdasarkan jam
* Relasi ke setiap lapangan

### Booking Lapangan

* Booking berdasarkan tanggal & jam
* Status booking:

  * pending
  * approved
  * rejected
  * cancelled

### Approval Booking (Admin)

* Setujui booking
* Tolak booking
* Batalkan booking

---

## Contoh Endpoint API

### Auth

```
POST   /api/register
POST   /api/login
```

### Lapangan

```
GET    /api/fields
POST   /api/fields
PUT    /api/fields/{id}
DELETE /api/fields/{id}
```

### Harga Lapangan

```
GET    /api/fields/{id}/prices
POST   /api/fields/{id}/prices
```

### Booking

```
GET    /api/bookings
POST   /api/bookings
PUT    /api/bookings/{id}/approve
PUT    /api/bookings/{id}/reject
```


## Cara Menjalankan Project

1. Clone repository

```bash
git clone https://github.com/USERNAME/api-booking-gor-laravel.git
```

2. Masuk ke folder project

```bash
cd api-booking-gor-laravel
```

3. Install dependency

```bash
composer install
```

4. Copy file environment

```bash
cp .env.example .env
```

5. Generate key

```bash
php artisan key:generate
```

6. Setting database di `.env`

```env
DB_DATABASE=db_booking_gor
DB_USERNAME=root
DB_PASSWORD=
```

7. Migrasi database (file sql ada di folder databases yaitu reservasi_lap.sql)

```bash
php artisan migrate
```

8. Jalankan server

```bash
php artisan serve
```

API dapat diakses di:

```
http://127.0.0.1:8000/api
```

---

## Integrasi Frontend

Backend ini digunakan oleh:

* Aplikasi Android (Kotlin)
* Komunikasi menggunakan JSON

---

## Author

**Muhammad Irfan Nuril Anwar**
Backend Developer (Laravel)

---

## Lisensi

Proyek ini dibuat untuk keperluan pembelajaran, tugas kuliah, dan portofolio pribadi.
