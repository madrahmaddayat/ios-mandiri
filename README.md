# ios-mandiri

Aplikasi iOS untuk mencari film berdasarkan genre, menggunakan data dari [TMDB](https://www.themoviedb.org).

## Fitur

- **List Genre**: menampilkan daftar genre film.
- **List Movie**: menampilkan daftar film berdasarkan genre yang dipilih, dengan endless scrolling.
- **Detail Movie**: menampilkan informasi utama film.
- **List Review**: menampilkan review penonton, dengan endless scrolling.
- **Watch Trailer**: memutar trailer YouTube di dalam aplikasi.

Setiap halaman menangani kondisi loading, berhasil, dan gagal. Jika data gagal dimuat, pengguna bisa mencoba lagi.

## Teknologi

- Swift dan UIKit (XIB)
- Arsitektur VIPER
- [RxSwift](https://github.com/ReactiveX/RxSwift) melalui Swift Package Manager
- URLSession untuk API dan gambar
- WebKit untuk memutar trailer

## Cara Menjalankan

Kebutuhan: Xcode 16 atau lebih baru, iOS 15 atau lebih baru, dan koneksi internet.

1. Clone repo ini.

   ```bash
   git clone https://github.com/madrahmaddayat/ios-mandiri.git
   ```

2. Buka `ios-mandiri.xcodeproj` di Xcode.
3. Tunggu sampai Xcode selesai mengunduh RxSwift.
4. Pilih simulator iPhone, lalu tekan `Cmd + R`.

## Struktur Project

```
ios-mandiri/
├── App/          AppDelegate dan SceneDelegate
├── Common/       Format teks, durasi, rating, dan tanggal
├── Modules/      GenreList, MovieList, MovieDetail, MovieReview, MovieVideo
├── Network/      API client, endpoint, pesan error, dan pemuat gambar
└── Resources/    Aset aplikasi
```

Setiap modul mengikuti VIPER:

| Bagian | Tugas |
|---|---|
| View | Menampilkan data dan meneruskan aksi pengguna ke Presenter |
| Interactor | Mengambil data dari API dan mengubahnya menjadi Entity |
| Presenter | Mengatur alur dan kondisi tampilan |
| Entity | Model data dan state halaman |
| Router | Membuat modul dan mengatur navigasi |
