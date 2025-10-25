import 'package:equatable/equatable.dart';

class ProviderDetailsEntity extends Equatable {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final CategoryModel? category;
  final String featuredTag;
  final String logo;
  final double averageRating;
  final int ratingsCount;
  final bool isActive;
  final String createdAt;
  final double? distanceKm;
  final int favoritesCount;
  final bool isFavorite;
  final int sharesCount;
  final String description;
  final String descriptionAr;
  final String descriptionEn;
  final List<GalleryItem> gallery;
  final List<String> phoneNumbers;
  final String whatsappNumber;
  final ContactUsEntity? socialMediaLinks;
  final List<WorkingTimeSlot> workingTimeSlots;
  final List<Branch> branches;
  final List<CommentEntity> comments;
  final int? eventsCount;
  final num lat;
  final num lng;  

  const ProviderDetailsEntity({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.category,
    required this.featuredTag,
    required this.logo,
    required this.averageRating,
    required this.lat,
    required this.lng,
    required this.ratingsCount,
    required this.isActive,
    required this.createdAt,
    required this.distanceKm,
    required this.favoritesCount,
    required this.isFavorite,
    required this.sharesCount,
    required this.description,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.gallery,
    required this.phoneNumbers,
    required this.whatsappNumber,
    required this.socialMediaLinks,
    required this.workingTimeSlots,
    required this.branches,
    required this.comments,
    required this.eventsCount,
  });

  static ProviderDetailsEntity example = const ProviderDetailsEntity(
    id: 1,
    name: "مقدم الخدمة",
    nameAr: "مقدم الخدمة",
    nameEn: "Provider Name",
    lat: 0,
    lng: 0,
    category: CategoryModel(
      id: 5,
      name: "مطاعم",
      nameAr: "مطاعم",
      nameEn: "Restaurants",
      image: "https://backend.balcony.moltaqadev.com/storage/9/restaurants.png",
      isActive: true,
      createdAt: "2025-06-25 07:09:47",
    ),
    featuredTag: "new",
    logo: "https://backend.balcony.moltaqadev.com/storage/14/logo.png",
    averageRating: 0,
    ratingsCount: 0,
    isActive: true,
    createdAt: "2025-06-25 12:41:30",
    distanceKm: null,
    favoritesCount: 0,
    isFavorite: false,
    sharesCount: 0,
    eventsCount: 0,
    description: "وصف مقدم الخدمة",
    descriptionAr: "وصف مقدم الخدمة",
    descriptionEn: "Provider description",
    gallery: [
      GalleryItem(
        id: 15,
        fileName: "logo.png",
        url: "https://backend.balcony.moltaqadev.com/storage/15/logo.png",
      ),
      GalleryItem(
        id: 16,
        fileName: "360_F_496206066_HYmGWIvruLGybzRVlCW7EKKXyKWOCh8L.jpg",
        url: "https://backend.balcony.moltaqadev.com/storage/16/360_F_496206066_HYmGWIvruLGybzRVlCW7EKKXyKWOCh8L.jpg",
      ),
    ],
    phoneNumbers: ["+966501234588", "+966501234577"],
    whatsappNumber: "+966501234567",
    socialMediaLinks: ContactUsEntity(
      facebook: "https://facebook.com/example",
      instagram: "https://instagram.com/example",
      snapchat: "https://snapchat.com/example",
      tiktok: "https://tiktok.com/@example",
      x: "https://x.com/example",
      mobiles: ["+966501234567"],
      youtube: "",
      whatsapp: "+966501234567",
    ),
    workingTimeSlots: [
      WorkingTimeSlot(
        day: "monday",
        times: [
          TimeRange(from: "08:00 AM", to: "07:00 PM"),
        ],
      ),
    ],
    branches: [
      Branch(
        id: 1,
        name: "فرع أول",
        nameAr: "فرع أول",
        nameEn: "First Branch",
        description: "وصف الفرع",
        descriptionAr: "وصف الفرع",
        descriptionEn: "Branch description",
        city: City(
          id: 1,
          name: "ابها",
          nameAr: "ابها",
          nameEn: "abha",
          isActive: true,
          createdAt: "2025-06-25 08:12:37",
        ),
        address: "الرياض السعودية",
        lat: 24.7136,
        lng: 46.6753,
        createdAt: "2025-06-25 12:41:30",
      ),
    ],
    comments: [
      CommentEntity.example,
      CommentEntity.example,
      CommentEntity.example,
      CommentEntity.example,
      CommentEntity.example,
    ],
  );

  factory ProviderDetailsEntity.fromJson(Map<String, dynamic> json) {
    return ProviderDetailsEntity(
      id: json['id'],
      name: json['name'] ?? "",
      nameAr: json['name_ar'] ?? "",
      lat: json['lat']?.toDouble() ?? 0,
      lng: json['lng']?.toDouble() ?? 0,
      nameEn: json['name_en'] ?? "",
      category: json['category_id'] != null ? CategoryModel.fromJson(json['category_id']) : null,
      featuredTag: json['_featured_tag'] ?? "",
      logo: json['logo'] ?? "",
      averageRating: (json['average_rating'] ?? 0).toDouble(),
      ratingsCount: json['comments_count'] ?? 0,
      isActive: json['is_active'] == 1,
      createdAt: json['created_at'] ?? "",
      distanceKm: json['distance_km']?.toDouble(),
      favoritesCount: json['favorites_count'] ?? 0,
      eventsCount: json['festivals_count'],
      isFavorite: json['is_favorite'] ?? false,
      sharesCount: json['shares_count'] ?? 0,
      description: json['description'] ?? "",
      descriptionAr: json['description_ar'] ?? "",
      descriptionEn: json['description_en'] ?? "",
      gallery: (json['gallery'] as List?)?.map((e) => GalleryItem.fromJson(e)).toList() ??
          [
            GalleryItem(
              id: 1,
              fileName: "",
              url: json["logo"],
            ),
          ],
      phoneNumbers: (json['phone_numbers'] as List?)?.map((e) => e.toString()).toList() ?? [],
      whatsappNumber: json['whatsapp_number'] ?? "",
      socialMediaLinks: json['social_media_links'] != null ? ContactUsEntity.fromJson(json['social_media_links']) : null,
      workingTimeSlots: (json['working_time_slots'] as List?)?.map((e) => WorkingTimeSlot.fromJson(e)).toList() ?? [],
      branches: (json['branches'] as List?)?.map((e) => Branch.fromJson(e)).toList() ?? [],
      comments: (json['comments'] as List?)?.map((e) => CommentEntity.fromJson(e)).toList() ?? [],
    );
  }
  // implement copyWith
  ProviderDetailsEntity copyWith({
    int? id,
    String? name,
    String? nameAr,
    String? nameEn,
    CategoryModel? category,
    String? featuredTag,
    String? logo,
    double? averageRating,
    int? ratingsCount,
    bool? isActive,
    String? createdAt,
    double? distanceKm,
    int? favoritesCount,
    bool? isFavorite,
    int? sharesCount,
    String? description,
    String? descriptionAr,
    String? descriptionEn,
    List<GalleryItem>? gallery,
    List<String>? phoneNumbers,
    String? whatsappNumber,
    ContactUsEntity? socialMediaLinks,
    List<WorkingTimeSlot>? workingTimeSlots,
    List<Branch>? branches,
    List<CommentEntity>? comments,
    num? lat,
    num? lng,
    int? eventsCount,
  }) {
    return ProviderDetailsEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      category: category ?? this.category,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      featuredTag: featuredTag ?? this.featuredTag,
      logo: logo ?? this.logo,
      averageRating: averageRating ?? this.averageRating,
      ratingsCount: ratingsCount ?? this.ratingsCount,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      distanceKm: distanceKm ?? this.distanceKm,
      favoritesCount: favoritesCount ?? this.favoritesCount,
      isFavorite: isFavorite ?? this.isFavorite,
      sharesCount: sharesCount ?? this.sharesCount,
      description: description ?? this.description,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      gallery: gallery ?? this.gallery,
      phoneNumbers: phoneNumbers ?? this.phoneNumbers,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      socialMediaLinks: socialMediaLinks ?? this.socialMediaLinks,
      workingTimeSlots: workingTimeSlots ?? this.workingTimeSlots,
      branches: branches ?? this.branches,
      comments: comments ?? this.comments,
      eventsCount: eventsCount ?? this.eventsCount,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        nameAr,
        nameEn,
        category,
        featuredTag,
        logo,
        averageRating,
        ratingsCount,
        isActive,
        createdAt,
        distanceKm,
        favoritesCount,
        isFavorite,
        sharesCount,
        description,
        lat,
        lng,
        descriptionAr,
        descriptionEn,
        gallery,
        phoneNumbers,
        whatsappNumber,
        socialMediaLinks,
        workingTimeSlots,
        branches,
        comments,
        eventsCount,
      ];
}

class CommentEntity extends Equatable {
  final int id;
  final String user;
  final String comment;
  final int rate;
  final String createdAt;

  const CommentEntity({
    required this.id,
    required this.user,
    required this.comment,
    required this.rate,
    required this.createdAt,
  });

  // implement example entity
  static const example = CommentEntity(
    id: 1,
    user: "User 1",
    comment: "This is a comment",
    rate: 5,
    createdAt: "2025-06-25 12:41:30",
  );

  factory CommentEntity.fromJson(Map<String, dynamic> json) {
    return CommentEntity(
      id: json['id'],
      user: json['user'],
      comment: json['comment'],
      rate: json['rate'],
      createdAt: json['created_at'],
    );
  }

  @override
  List<Object?> get props => [id, user, comment, rate, createdAt];
}

class CategoryModel extends Equatable {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String image;
  final bool isActive;
  final String createdAt;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.image,
    required this.isActive,
    required this.createdAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      image: json['image'] ?? "",
      isActive: json['is_active'] == 1,
      createdAt: json['created_at'],
    );
  }

  @override
  List<Object?> get props => [id];
}

class GalleryItem extends Equatable {
  final int id;
  final String fileName;
  final String url;

  const GalleryItem({
    required this.id,
    required this.fileName,
    required this.url,
  });

  factory GalleryItem.fromJson(Map<String, dynamic> json) {
    return GalleryItem(
      id: json['id'],
      fileName: json['file_name'],
      url: json['url'],
    );
  }

  @override
  List<Object?> get props => [id];
}

class SocialMediaLinks extends Equatable {
  final String x;
  final String tiktok;
  final String facebook;
  final String snapchat;
  final String instagram;

  const SocialMediaLinks({
    required this.x,
    required this.tiktok,
    required this.facebook,
    required this.snapchat,
    required this.instagram,
  });

  factory SocialMediaLinks.fromJson(Map<String, dynamic> json) {
    return SocialMediaLinks(
      x: json['x'],
      tiktok: json['tiktok'],
      facebook: json['facebook'],
      snapchat: json['snapchat'],
      instagram: json['instagram'],
    );
  }

  @override
  List<Object?> get props => [x, tiktok, facebook, snapchat, instagram];
}

class WorkingTimeSlot extends Equatable {
  final String day;
  final List<TimeRange> times;

  const WorkingTimeSlot({
    required this.day,
    required this.times,
  });

  factory WorkingTimeSlot.fromJson(Map<String, dynamic> json) {
    return WorkingTimeSlot(
      day: json['day'],
      times: (json['times'] as List).map((e) => TimeRange.fromJson(e)).toList(),
    );
  }

  @override
  List<Object?> get props => [day];
}

class TimeRange extends Equatable {
  final String from;
  final String to;

  const TimeRange({required this.from, required this.to});

  factory TimeRange.fromJson(Map<String, dynamic> json) {
    return TimeRange(
      from: json['from'],
      to: json['to'],
    );
  }

  @override
  List<Object?> get props => [from, to];
}

class Branch extends Equatable {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final String description;
  final String descriptionAr;
  final String descriptionEn;
  final City? city;
  final String address;
  final double lat;
  final double lng;
  final String createdAt;

  const Branch({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.description,
    required this.descriptionAr,
    required this.descriptionEn,
    this.city,
    required this.address,
    required this.lat,
    required this.lng,
    required this.createdAt,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      description: json['description'],
      descriptionAr: json['description_ar'],
      descriptionEn: json['description_en'],
      city: json['city_id'] != null ? City.fromJson(json['city_id']) : null,
      address: json['address'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      createdAt: json['created_at'],
    );
  }

  @override
  List<Object?> get props => [id];
}

class City extends Equatable {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final bool isActive;
  final String createdAt;

  const City({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.isActive,
    required this.createdAt,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      isActive: json['is_active'] == 1,
      createdAt: json['created_at'],
    );
  }

  @override
  List<Object?> get props => [id];
}

class ContactUsEntity extends Equatable {
  const ContactUsEntity({
    required this.x,
    required this.tiktok,
    required this.instagram,
    required this.facebook,
    required this.snapchat,
    required this.youtube,
    required this.whatsapp,
    required this.mobiles,
  });

  final String x;
  final String tiktok;
  final String instagram;
  final String facebook;
  final String snapchat;
  final String youtube;
  final String whatsapp;
  final List<String> mobiles;

  List<String> get getSocialLinks {
    return [
      if (x.isNotEmpty) x,
      if (tiktok.isNotEmpty) tiktok,
      if (instagram.isNotEmpty) instagram,
      if (facebook.isNotEmpty) facebook,
      if (snapchat.isNotEmpty) snapchat,
      if (youtube.isNotEmpty) youtube,
    ];
  }

  @override
  List<Object?> get props => [x, tiktok, instagram, facebook, snapchat, youtube, whatsapp, mobiles];

  factory ContactUsEntity.fromJson(Map<String, dynamic> json) {
    return ContactUsEntity(
      x: json['x'] ?? "",
      tiktok: json['tiktok'] ?? "",
      instagram: json['instagram'] ?? "",
      facebook: json['facebook'] ?? "",
      snapchat: json['snapchat'] ?? "",
      youtube: json['youtube'] ?? '',
      mobiles: json['mobile'] != null ? List<String>.from(json['mobile']) : [],
      whatsapp: json['whatsapp'] ?? "",
    );
  }
}
