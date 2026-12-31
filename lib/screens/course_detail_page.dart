import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/student_identity.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';
import 'course_form_page.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, required this.course});

  final Course course;

  Future<void> _confirmDelete(BuildContext context, Course current) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Hapus Course'),
        content: Text('Yakin ingin menghapus "${current.title}" (${current.code})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogCtx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final err = await context.read<CourseProvider>().deleteCourse(current);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          err == null
              ? 'Course ${current.code} berhasil dihapus.'
              : 'Gagal menghapus: $err',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
    if (err == null) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final latest = provider.courses.firstWhere(
      (c) => c.code == course.code,
      orElse: () => course,
    );
    final isFavorite = provider.isFavorite(latest.code);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('${latest.code} - Detail Course'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: isFavorite ? 'Hapus favorite' : 'Tambah favorite',
            onPressed: () =>
                context.read<CourseProvider>().toggleFavorite(latest.code),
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
                latest.title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text('ID: ${latest.id ?? "-"}')),
                  Chip(label: Text(latest.code)),
                  Chip(label: Text('${latest.credits} SKS')),
                  Chip(label: Text(latest.status.toUpperCase())),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Deskripsi Mata Kuliah',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(latest.description, style: const TextStyle(height: 1.5)),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CourseFormPage(existing: latest),
                    ),
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text('Edit Course'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => _confirmDelete(context, latest),
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                label: const Text('Hapus Course',
                    style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
