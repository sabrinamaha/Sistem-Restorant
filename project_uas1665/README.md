# Sistem Cafe - Project UAS Pemrograman Berorientasi Objek (Dart)

## Identitas Mahasiswa

**Nama :** Sabrina Maharani
**NIM :** *(251240001665)*

---

# Tema Aplikasi

Sistem Cafe berbasis Command Line Interface (CLI) menggunakan bahasa pemrograman Dart dengan menerapkan konsep Pemrograman Berorientasi Objek (Object Oriented Programming).

---

# Deskripsi Program

Program ini merupakan aplikasi sederhana untuk mengelola menu cafe. Pengguna dapat menambahkan menu makanan atau minuman, melihat daftar menu yang telah dipilih, mencari menu berdasarkan nama, menghitung total harga seluruh menu, serta melakukan simulasi penyimpanan data.

---

# Fitur Program

1. Tambah Menu

   * Menambahkan menu makanan.
   * Menambahkan menu minuman.

2. Lihat Semua Menu

   * Menampilkan seluruh menu yang telah dipilih.

3. Cari Menu

   * Mencari menu berdasarkan nama.

4. Hitung Total Harga

   * Menghitung total harga seluruh menu menggunakan Higher Order Function (`fold()`).

5. Simpan Data

   * Simulasi penyimpanan data menggunakan `Future` dan `async/await`.

6. Keluar

   * Menutup aplikasi.

---

# Konsep OOP yang Digunakan

### 1. Class dan Object

Program terdiri dari beberapa class:

* Menu (Class Induk)
* Makanan (Class Turunan)
* Minuman (Class Turunan)
* CafeManager
* DataTidakValidException

### 2. Encapsulation

Menggunakan field private:

* `_nama`
* `_harga`

Serta menggunakan getter dan setter untuk validasi data.

### 3. Inheritance

Class `Makanan` dan `Minuman` mewarisi class `Menu`.

### 4. Polymorphism

Method `tampilkanInfo()` dioverride pada masing-masing class turunan.

### 5. Collection

Menggunakan `List<Menu>` untuk menyimpan seluruh data menu.

### 6. Higher Order Function

Menggunakan:

* `where()` untuk pencarian data.
* `fold()` untuk menghitung total harga.

### 7. Exception Handling

Menggunakan Custom Exception:

* `DataTidakValidException`

serta `try-catch` untuk menangani kesalahan input.

### 8. Async / Await

Menggunakan `Future.delayed()` untuk simulasi proses penyimpanan data.

---

# Struktur Folder

```
project_cafe/
│
├── bin/
│   └── main.dart
│
├── lib/
│   ├── models/
│   │   ├── menu.dart
│   │   ├── makanan.dart
│   │   └── minuman.dart
│   │
│   ├── controllers/
│   │   └── cafe_manager.dart
│   │
│   └── exceptions/
│       └── data_tidak_valid_exception.dart
│
└── README.md
```

---

# Daftar Menu Cafe

## Makanan

| Nama Menu   |    Harga |
| ----------- | -------: |
| Nasi Goreng | Rp18.000 |
| Mie Ayam    | Rp15.000 |
| Ayam Geprek | Rp20.000 |
| Bakso       | Rp17.000 |
| Sate Ayam   | Rp25.000 |

## Minuman

| Nama Menu   |    Harga |
| ----------- | -------: |
| Es Teh      |  Rp5.000 |
| Es Jeruk    |  Rp7.000 |
| Kopi Hitam  | Rp10.000 |
| Cappuccino  | Rp15.000 |
| Jus Alpukat | Rp12.000 |

---

# Cara Menjalankan Program

1. Pastikan Dart SDK telah terpasang.
2. Buka project menggunakan Visual Studio Code.
3. Buka Terminal.
4. Jalankan perintah berikut:

```
dart pub get
```

Kemudian jalankan program:

```
dart run
```

atau

```
dart run bin/main.dart
```

---

# Kesimpulan

Program Sistem Cafe ini dibuat untuk memenuhi tugas Ujian Akhir Semester mata kuliah Pemrograman Berorientasi Objek menggunakan bahasa Dart. Program telah menerapkan konsep Object Oriented Programming meliputi Encapsulation, Inheritance, Polymorphism, Collection, Higher Order Function, Exception Handling, dan Async/Await sesuai dengan ketentuan yang diberikan.
