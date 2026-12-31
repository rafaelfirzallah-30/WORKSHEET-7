# Dokumentasi Debugging State Management (Tahap 15)

**Mahasiswa:** Moch Rafael Firzallah (`2415051083` • `PTI 5B`)  
**Project:** Course Explorer v2 — Pertemuan 6

## Kasus A — `notifyListeners()` Dihapus Sementara
- **Gejala:** Ketika tombol favorite ditekan, isi `favorites` di dalam `CourseProvider` berubah, tetapi UI tidak ikut diperbarui.
- **Penyebab:** Widget listener (`context.watch` / `Consumer`) tidak mendapat sinyal untuk melakukan rebuild.
- **Perbaikan:** Pastikan `notifyListeners()` selalu dipanggil setelah mutasi state di dalam `toggleFavorite()` dan di akhir `loadCourses()`.

## Kasus B — Memanggil Provider di Atas `ChangeNotifierProvider`
- **Gejala:** Muncul runtime error `ProviderNotFoundException: Error: Could not find the correct Provider<CourseProvider> above this Widget`.
- **Penyebab:** `BuildContext` yang dipakai berada pada level ancestor di atas `ChangeNotifierProvider`.
- **Perbaikan:** Pindahkan `ChangeNotifierProvider` ke root (`CourseExplorerApp`) di atas `MaterialApp`, atau gunakan `Builder` untuk mengambil `context` di bawah provider.

## Kasus C — Error pada `CourseService`
- **Gejala:** Pemanggilan `repository.getCourses(simulateError: true)` melempar `Exception`.
- **Penanganan:** `CourseProvider.loadCourses()` menangkap exception pada blok `try/catch`, mengisi field `error`, lalu `finally` menonaktifkan `isLoading` dan memanggil `notifyListeners()`.
- **Hasil UI:** Halaman menampilkan kartu error dengan pesan yang jelas dan tombol **Coba Lagi / Muat Ulang**.

## Kasus D — Perubahan State Setelah Operasi Async
- **Gejala:** Potensi error `setState() called after dispose()` atau penggunaan `BuildContext` lintas async gap.
- **Perbaikan:** Cek `if (!mounted) return;` setelah `await` pada `StatefulWidget` (`ProfilePage._submitFeedback()` dan `ResponsiveShell.initState()` post-frame callback).
