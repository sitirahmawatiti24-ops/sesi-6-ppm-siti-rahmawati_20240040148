# 📢 NusaInfo

Aplikasi Flutter sederhana untuk membaca dan membuat pengumuman dengan mengambil data dari REST API publik [JSONPlaceholder](https://jsonplaceholder.typicode.com) memakai package `http`. Proyek ini dibuat sebagai **Tugas Sesi 6: Integrasi API dan HTTP**.

## Fitur

| Halaman | Endpoint | Keterangan |
|---|---|---|
| Home Screen | `GET /posts` | Daftar pengumuman dengan `FutureBuilder` + `ListView.builder`, indikator loading, pesan error, tombol **Coba Lagi**, dan `RefreshIndicator` (tarik ke bawah). |
| Detail Screen | `GET /posts/{id}/comments` | Isi pengumuman dan daftar komentarnya (dengan loading, error, dan tombol Coba Lagi sendiri). |
| Add Post Screen | `POST /posts` | Form judul dan isi dengan validasi `GlobalKey<FormState>`. Data dikirim dengan `jsonEncode()`. |

Setelah pengumuman berhasil dibuat, Home Screen menampilkan `SnackBar` (dari hasil `await Navigator.push()`), dan pengumuman baru muncul di bagian atas daftar dengan label **Baru**.

## Struktur Proyek

```
lib/
├── models/
│   └── post.dart              # Post & Comment (fromJson / toJson)
├── services/
│   └── post_service.dart      # semua request HTTP + ApiException
├── screens/
│   ├── home_screen.dart
│   ├── detail_screen.dart
│   └── add_post_screen.dart
└── main.dart
```

## Cara Kerja `PostService`

Setiap method mengikuti urutan yang sama:

1. **Buat alamat**: `Uri.https('jsonplaceholder.typicode.com', '/posts')`
2. **Kirim request**: `client.get(...)` / `client.post(...)` dengan timeout 10 detik
3. **Cek status code**: `200` untuk GET, `201` untuk POST, selain itu melempar `ApiException`
4. **Ubah JSON menjadi objek**: `jsonDecode` lalu `Post.fromJson` / `Comment.fromJson`

Semua kegagalan (internet mati, timeout, status code salah, JSON rusak) diubah menjadi `ApiException` berisi pesan bahasa Indonesia yang langsung ditampilkan ke pengguna. Future dipanggil di `initState()`, bukan di dalam `build()`, supaya request tidak terulang setiap widget dibangun ulang.

## Cara Menjalankan

Prasyarat: [Flutter SDK](https://docs.flutter.dev/get-started/install) terpasang dan perangkat/emulator tersedia.

```bash
# 1. Buat folder platform (android, ios, web, dll.) jika belum ada
flutter create --project-name nusa_info .

# 2. Unduh dependensi
flutter pub get

# 3. Jalankan
flutter run
```

> **Android rilis:** pastikan `android/app/src/main/AndroidManifest.xml` memuat
> `<uses-permission android:name="android.permission.INTERNET" />` di atas tag `<application>`.
> Mode debug sudah otomatis memilikinya, tetapi APK rilis membutuhkannya.

Menjalankan pengujian model:

```bash
flutter test
```

## Screenshot

### Home Screen
<img width="1535" height="821" alt="Screenshot 2026-11-29 063246" src="https://github.com/user-attachments/assets/86c1ae6c-30dd-4a3f-9250-bb9f5b8e51ea" />

### Detail Screen
<img width="1535" height="817" alt="Screenshot 2026-11-29 063310" src="https://github.com/user-attachments/assets/38c45b09-8e2f-42d1-98bb-ec07f29cb762" />


### Add Post Screen
<img width="1535" height="817" alt="Screenshot 2026-11-29 063411" src="https://github.com/user-attachments/assets/9140aec5-bb57-4092-9a5c-27775b87c40f" />


### SnackBar setelah pengumuman berhasil dibuat
<img width="1535" height="815" alt="Screenshot 2026-11-29 063423" src="https://github.com/user-attachments/assets/529acda2-e31f-4448-aeae-916f9a346776" />


### Pesan error saat internet mati
<img width="1535" height="821" alt="Screenshot 2026-11-29 063453" src="https://github.com/user-attachments/assets/7719d9af-efe2-4e10-a948-71cfaf3cb8a3" />


## Catatan

- JSONPlaceholder adalah API tiruan: request `POST` dibalas sukses (`201`, ID `101`) tetapi **data tidak benar-benar disimpan**. Karena itu pengumuman baru hanya ditampilkan di memori aplikasi dan hilang saat aplikasi ditutup.
- Komentar untuk pengumuman baru (ID 101) kosong karena tidak ada di server.

## Pembuat

Nama: Siti Rahmaawati
NIM: 20240040148
