import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:intl/intl.dart';

class EventDetailsEntity {
  final int id;
  final String name;
  final EventSponsor festivalProvider;
  final String description;
  final String usagePolicy;
  final double lat;
  final double lng;
  final String address;
  final DateTime festivalDate;
  final DateTime startTime;
  final DateTime endTime;
  final String? nameEn;
  final String? image;
  final String? price;
  final bool? isFavorite;
  final double? averageRating;
  final String? festivalTax;
  final int? isActive;
  final String? createdAt;
  final int? rateCount;
  final int? favoritesCount;
  final String? shareUrl;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? usagePolicyAr;
  final String? usagePolicyEn;
  final List<CommentEntity> comments;

  EventDetailsEntity({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.festivalProvider,
    required this.image,
    required this.price,
    required this.isFavorite,
    required this.averageRating,
    required this.festivalTax,
    required this.isActive,
    required this.createdAt,
    required this.rateCount,
    required this.favoritesCount,
    required this.address,
    required this.lat,
    required this.lng,
    required this.festivalDate,
    required this.startTime,
    required this.endTime,
    required this.shareUrl,
    required this.description,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.usagePolicy,
    required this.usagePolicyAr,
    required this.usagePolicyEn,
    required this.comments,
  });

  factory EventDetailsEntity.fromJson(Map<String, dynamic> json) {
    return EventDetailsEntity(
      id: json['id'],
      name: json['name'],
      nameEn: json['name_en'],
      festivalProvider: EventSponsor.fromJson(json['festival_provider']),
      image: json['image'],
      price: json['price'],
      isFavorite: json['is_favorite'],
      averageRating: json["average_rating"] != null
          ? (json['average_rating'] as num).toDouble()
          : null,
      festivalTax: json['festival_tax'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      rateCount: json['rate_count'],
      favoritesCount: json['favorites_count'],
      address: json['address'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      festivalDate: DateTime.parse(json['festival_date']),
      startTime: DateFormat.Hm()
          .parse(json['start_time']), // DateTime.parse(json['start_time']),
      endTime: DateFormat.Hm().parse(json['end_time']),
      shareUrl: json['share_url'],
      description: json['description'],
      descriptionAr: json['description_ar'],
      descriptionEn: json['description_en'],
      usagePolicy: json['usage_policy'],
      usagePolicyAr: json['usage_policy_ar'],
      usagePolicyEn: json['usage_policy_en'],
      comments: json['comments'] != null
          ? (json['comments'] as List<dynamic>)
              .map((e) => CommentEntity.fromJson(e))
              .toList()
          : [],
    );
  }

  static EventDetailsEntity get example => EventDetailsEntity(
        id: 1,
        name: 'Spring Festival',
        nameEn: 'Spring Festival',
        festivalProvider: EventSponsor(id: 10, name: 'Sponsor Name', logo: ""),
        image: 'https://example.com/image.jpg',
        price: '100',
        isFavorite: false,
        averageRating: 4.5,
        festivalTax: '10',
        isActive: 1,
        createdAt: '2024-06-01T12:00:00Z',
        rateCount: 20,
        favoritesCount: 5,
        address: '123 Festival Street, City',
        lat: 24.7136,
        lng: 46.6753,
        festivalDate: DateTime.now(),
        startTime: DateTime.now(),
        endTime: DateTime.now(),
        shareUrl: 'https://example.com/share/spring-festival',
        description: 'A fun spring festival for all ages.',
        descriptionAr: 'مهرجان ربيعي ممتع لجميع الأعمار.',
        descriptionEn: 'A fun spring festival for all ages.',
        usagePolicy: 'No outside food allowed.',
        usagePolicyAr: 'لا يسمح بالطعام الخارجي.',
        usagePolicyEn: 'No outside food allowed.',
        comments: [],
      );
}
