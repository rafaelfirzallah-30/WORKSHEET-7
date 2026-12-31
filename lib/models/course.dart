class Course {
  final int? id;
  final String code;
  final String title;
  final int credits;
  final String status;
  final String category;
  final String description;

  const Course({
    this.id,
    required this.code,
    required this.title,
    required this.credits,
    this.status = 'planned',
    this.category = 'Mobile Dev',
    this.description = 'Materi praktikum pengembangan aplikasi mobile Flutter.',
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'];
    final rawCredits = json['credits'];
    return Course(
      id: rawId is int ? rawId : int.tryParse('$rawId'),
      code: (json['code'] as String?) ?? 'MOB${rawId ?? 0}',
      title: (json['title'] as String?) ?? '-',
      credits: rawCredits is int
          ? rawCredits
          : int.tryParse('$rawCredits') ?? 2,
      status: (json['status'] as String?) ?? 'planned',
      category: (json['category'] as String?) ?? 'Mobile Dev',
      description: (json['description'] as String?) ??
          (json['body'] as String?) ??
          'Materi praktikum pengembangan aplikasi mobile Flutter.',
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'title': title,
        'credits': credits,
        'status': status,
      };

  Course copyWith({
    int? id,
    String? code,
    String? title,
    int? credits,
    String? status,
    String? category,
    String? description,
  }) {
    return Course(
      id: id ?? this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      credits: credits ?? this.credits,
      status: status ?? this.status,
      category: category ?? this.category,
      description: description ?? this.description,
    );
  }
}
