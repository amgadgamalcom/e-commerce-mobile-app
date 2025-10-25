import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';

class ProductDetailsEntity {
  final int id;
  final String title;
  final String description;
  final String price;
  final String? discountPrice;
  final SystemStore provider;
  final List<CommentEntity> comments;
  final List<GalleryItem> gallery;
  final List<ShopNowProductEntity> relatedProducts;
  final String averageRating;
  final String reviewsCount;
  final int availableQuantity;
  final String shareUrl;
  bool isFavorite;
  final CategoryModel category;

  ProductDetailsEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.discountPrice,
    required this.price,
    required this.provider,
    required this.comments,
    required this.shareUrl,
    required this.gallery,
    required this.relatedProducts,
    required this.averageRating,
    required this.reviewsCount,
    required this.availableQuantity,
    this.isFavorite = false,
    required this.category,
  });

  // implment from json and to map
  factory ProductDetailsEntity.fromJson(Map<String, dynamic> json) {
    return ProductDetailsEntity(
      id: json['id'],
      title: json['name'],
      shareUrl: json['share_url'] ?? "",
      description: json['description'],
      price: json['price']["original"].toString(),
      discountPrice: json['price']["current"] != json['price']["original"]
          ? json['price']["current"].toString()
          : null,
      provider: SystemStore.fromJson(json['system_store']),
      // provider: ProviderDetailsEntity.example,
      comments: (json['comments'] as List)
          .map((e) => CommentEntity.fromJson(e))
          .toList(),
      gallery: (json['product_gallery'] as List)
          .map((e) => GalleryItem.fromJson(e))
          .toList(),
      relatedProducts: (json['similar_products'] as List)
          .map((e) => ShopNowProductEntity.fromJson(e))
          .toList(),
      averageRating: json['average_rating'].toString(),
      reviewsCount: json['comments_count'].toString(),
      // availableQuantity: json['availableQuantity'],
      availableQuantity: 999,
      isFavorite: json['is_favorite'],
      category: CategoryModel.fromJson(json['product_category_id']),
    );
  }

  // implment example
  static ProductDetailsEntity example = ProductDetailsEntity(
    id: 1,
    title: "منتج واحد",
    description: "الديسكريبشن",
    price: "10",
    discountPrice: "5",
    shareUrl: "asd",
    provider: SystemStore(
      name: "اسم المتجر",
      logo: "https://via.placeholder.com/150",
    ),
    comments: const [
      CommentEntity(
        id: 0,
        user: "امجد جمال",
        comment: 'كومنت',
        rate: 3,
        createdAt: "createdAt",
      ),
      CommentEntity(
        id: 0,
        user: "امجد جمال",
        comment: 'كومنت',
        rate: 3,
        createdAt: "createdAt",
      ),
      CommentEntity(
        id: 0,
        user: "امجد جمال",
        comment: 'كومنت',
        rate: 3,
        createdAt: "createdAt",
      ),
      CommentEntity(
        id: 0,
        user: "امجد جمال",
        comment: 'كومنت',
        rate: 3,
        createdAt: "createdAt",
      ),
      CommentEntity(
        id: 0,
        user: "امجد جمال",
        comment: 'كومنت',
        rate: 3,
        createdAt: "createdAt",
      ),
      CommentEntity(
        id: 0,
        user: "امجد جمال",
        comment: 'كومنت',
        rate: 3,
        createdAt: "createdAt",
      ),
    ],
    gallery: ProviderDetailsEntity.example.gallery,
    relatedProducts: [
      ShopNowProductEntity.example,
      ShopNowProductEntity.example,
      ShopNowProductEntity.example,
      ShopNowProductEntity.example,
      ShopNowProductEntity.example,
      ShopNowProductEntity.example,
    ],
    averageRating: "4.5",
    reviewsCount: "10",
    availableQuantity: 10,
    category: CategoryModel(
      id: 1,
      name: "التصنيف",
      image: "https://via.placeholder.com/150",
      nameAr: "التصنيف",
      nameEn: "Category",
      isActive: true,
      createdAt: DateTime.now().toString(),
    ),
  );
}

class SystemStore {
  final String? name, logo, description;
  final ContactUsEntity? contactUsEntity;
  final double? averageRate;

  SystemStore({
    this.name,
    this.description,
    this.logo,
    this.averageRate,
    this.contactUsEntity,
  });
  factory SystemStore.fromJson(Map<String, dynamic> json) {
    return SystemStore(
      name: json['name'],
      description: json["description"],
      logo: json['logo'],
      averageRate: json["average_rate"],
      contactUsEntity: ContactUsEntity.fromJson(json),
    );
  }
  // implment example entity with dummy data
  static SystemStore example = SystemStore(
    name: "اسم المتجر",
    logo: "https://via.placeholder.com/150",
    averageRate: 4,
    contactUsEntity: const ContactUsEntity(
      mobiles: [],
      x: "01000000000",
      tiktok: "https://www.tiktok.com/@user",
      instagram: "https://www.instagram.com/user",
      facebook: "https://www.facebook.com/user",
      snapchat: "https://www.snapchat.com/add/user",
      youtube: "https://www.youtube.com/user",
      whatsapp: "https://api.whatsapp.com/send?phone=01000000000",
    ),
  );
}
