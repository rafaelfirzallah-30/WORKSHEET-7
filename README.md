# Course Explorer v2 — Worksheet 6

Aplikasi Flutter terstruktur dengan **State Management (Provider / ChangeNotifier)** dan **Mobile Application Architecture** (Model → Service → Repository → Provider → UI).

## Identitas Mahasiswa
- **Nama:** Moch Rafael Firzallah
- **NIM:** 2415051083
- **Kelas:** PTI 5B
- **Program Studi:** Pendidikan Teknik Informatika (Semester 5)
- **Repository:** https://github.com/rafaelfirzallah-30/WORKSHEET-6.git

## Alur Dependency & Data
```text
Presentation (screens/ & widgets/)
        │  context.watch / context.select / context.read
        ▼
Provider / ViewModel (providers/course_provider.dart)
        │  getCourses()
        ▼
Repository (repositories/course_repository.dart)
        │  loadCourses()
        ▼
Service (services/course_service.dart)
        │  rootBundle + jsonDecode + Course.fromJson
        ▼
Asset JSON (assets/data/student_data.json)
```

## Tanggung Jawab Setiap Folder (`lib/`)
| Folder | Tanggung Jawab |
|---|---|
| `core/` | Konstanta identitas mahasiswa (`studentName`, `studentId`, `studentClass`). |
| `models/` | Representasi data terketik (`Course`) beserta `Course.fromJson()` / `toJson()`. |
| `services/` | Akses sumber data teknis (`rootBundle`, `jsonDecode`, simulasi error). |
| `repositories/` | Abstraksi sumber data antara Provider dan Service agar mudah diganti API/DB. |
| `providers/` | State holder (`CourseProvider extends ChangeNotifier`) untuk async state & shared favorites. |
| `screens/` | Halaman utama (`HomePage`, `CoursesPage`, `FavoritesPage`, `CourseDetailPage`, `ProfilePage`, `ResponsiveShell`). |
| `widgets/` | Komponen UI reusable (`CourseCard`, `StudentIdentityBanner`). |

## Hasil Audit Arsitektur (Tahap 16)
- `lib/screens/` dan `lib/widgets/`: **0** pemanggilan `rootBundle` atau `jsonDecode`.
- `lib/services/`: **0** import widget UI (`package:flutter/material.dart`).
- `lib/providers/`: **0** penyimpanan `BuildContext` sebagai state.

## Cara Menjalankan
```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

## Endpoint REST Latihan (Tahap 1)
- **URL:** `https://jsonplaceholder.typicode.com/posts?_limit=3`
- **HTTP Method:** `GET`
- **Status Code:** `200 OK`
- **Resource:** `posts` (dipetakan ke model `courses` untuk latihan REST)
- **Field JSON:** `userId`, `id`, `title`, `body`
