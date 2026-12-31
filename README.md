# Course Data Manager — Worksheet 7

Pengembangan lanjutan dari **Course Explorer v2** (Pertemuan 6) menuju integrasi **RESTful API, Backend Service (Supabase), dan PostgreSQL CRUD**.

## Identitas Mahasiswa
- **Nama:** Moch Rafael Firzallah
- **NIM:** 2415051083
- **Kelas:** PTI 5B
- **Repository:** https://github.com/rafaelfirzallah-30/WORKSHEET-7.git

## Endpoint REST Latihan (Tahap 1–9)
- **Base URL:** `https://jsonplaceholder.typicode.com`
- **Sample GET:** `https://jsonplaceholder.typicode.com/posts?_limit=3` (`200 OK`)
- **Resource:** `courses` (via `CourseApiService`)
- **Field JSON:** `id`, `code`, `title`, `credits`, `status` (default `'planned'`)

## Backend Supabase (Tahap 10–16)
- Schema & RLS policy praktikum tersedia di `supabase/schema.sql`.
- Konfigurasi **tidak** menyimpan `service_role` key ataupun credential di source code.
- Ganti data source aktif cukup di satu baris pada `lib/main.dart`:
  - `CourseSupabaseService()` (default)
  - `CourseApiService(AppConfig.apiBaseUrl)` (REST API)

## Cara Menjalankan
```bash
flutter pub get
flutter analyze
flutter test

# Dengan project Supabase Anda:
flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLISHABLE_OR_ANON_KEY
```

## Arsitektur
`Presentation (screens/ & widgets/) -> CourseProvider -> CourseRepository -> CourseDataSource (CourseApiService / CourseSupabaseService) -> REST API / Supabase PostgreSQL`

## Security Checklist (Tahap 17)
- Tidak ada `service_role` key, password, token rahasia, atau `.env` di repository.
- Validasi UI (`CourseFormPage`) bukan pengganti validasi/authorization backend (RLS).
- Guard `isSaving` mencegah submit ganda dan `context.mounted` diperiksa setelah `await`.
