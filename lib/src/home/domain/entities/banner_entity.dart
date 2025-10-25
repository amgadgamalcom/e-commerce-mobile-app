import 'package:equatable/equatable.dart';

class BannerEntity extends Equatable {
  final int id;
  final String title;
  final String titleAr;
  final String titleEn;
  final String image;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  final DateTime createdAt;

  const BannerEntity({
    required this.id,
    required this.title,
    required this.titleAr,
    required this.titleEn,
    required this.image,
    required this.startDate,
    required this.endDate,
    required this.isActive,
    required this.createdAt,
  });

  factory BannerEntity.fromJson(Map<String, dynamic> json) {
    return BannerEntity(
      id: json['id'] as int,
      title: json['title'] ?? "",
      titleAr: json['title_ar'] ?? "",
      titleEn: json['title_en'] ?? "",
      image: json['image'] ?? "",
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      isActive: (json['is_active'] as int) == 1,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
  static BannerEntity get example => BannerEntity(
        id: 0,
        title: '',
        titleAr: '',
        titleEn: '',
        image: '',
        startDate: DateTime.now(),
        endDate: DateTime.now(),
        isActive: false,
        createdAt: DateTime.now(),
      );
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'title_ar': titleAr,
      'title_en': titleEn,
      'image': image,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        id,
        title,
        titleAr,
        titleEn,
        image,
        startDate,
        endDate,
        isActive,
        createdAt,
      ];
}
