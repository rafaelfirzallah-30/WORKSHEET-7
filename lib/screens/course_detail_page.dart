import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/student_identity.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<CourseProvider>().isFavorite(course.code);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('${course.code} - Detail Course'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: isFavorite ? 'Hapus favorite' : 'Tambah favorite',
            onPressed: () {
              context.read<CourseProvider>().toggleFavorite(course.code);
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red.shade200 : Colors.white,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: scheme.primaryContainer,
                child: const Padding(
                  padding: EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(Icons.person_pin, size: 28),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Mahasiswa: $studentHeaderLabel',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                course.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.tag, size: 16),
                    label: Text(course.code),
                  ),
                  Chip(
                    avatar: const Icon(Icons.schedule, size: 16),
                    label: Text('${course.credits} SKS'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.flag, size: 16),
                    label: Text(course.status.toUpperCase()),
                  ),
                  Chip(
                    avatar: const Icon(Icons.category, size: 16),
                    label: Text(course.category),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'Deskripsi Mata Kuliah',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                course.description,
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
              const SizedBox(height: 16),
              Card(
                color: isFavorite ? Colors.red.shade50 : Colors.grey.shade100,
                child: ListTile(
                  leading: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.grey.shade700,
                  ),
                  title: Text(
                    isFavorite
                        ? 'Tersimpan di Favorites (Shared State)'
                        : 'Belum disimpan di Favorites',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Status ini sinkron langsung melalui CourseProvider.',
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () {
                  final provider = context.read<CourseProvider>();
                  provider.toggleFavorite(course.code);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(
                          provider.isFavorite(course.code)
                              ? '${course.code} ditambahkan ke favorites'
                              : '${course.code} dihapus dari favorites',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                },
                icon: Icon(
                  isFavorite ? Icons.favorite_border : Icons.favorite,
                ),
                label: Text(
                  isFavorite
                      ? 'Hapus dari Favorites'
                      : 'Simpan ke Favorites',
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
