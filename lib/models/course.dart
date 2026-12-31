class Course {
  final String code;
  final String title;
  final int credits;
  final String status;
  final String category;
  final String description;

  const Course({
    required this.code,
    required this.title,
    required this.credits,
    required this.status,
    required this.category,
    required this.description,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      code: json['code'] as String,
      title: json['title'] as String,
      credits: json['credits'] as int,
      status: json['status'] as String,
      category: (json['category'] as String?) ?? 'Umum',
      description: (json['description'] as String?) ??
          'Materi praktikum pengembangan aplikasi mobile Flutter.',
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'title': title,
        'credits': credits,
        'status': status,
        'category': category,
        'description': description,
      };
}
