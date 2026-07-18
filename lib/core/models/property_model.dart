/// Property model for StayAI listings
class PropertyModel {
  final String id;
  final String ownerId;
  final String ownerName;
  final String? ownerImage;
  final String title;
  final String description;
  final String type;
  final double price;
  final String priceUnit;
  final List<String> images;
  final String address;
  final String city;
  final String state;
  final String pincode;
  final double? latitude;
  final double? longitude;
  final List<String> amenities;
  final String genderPreference;
  final String occupancyType;
  final int totalRooms;
  final int availableRooms;
  final bool isAvailable;
  final bool isVerified;
  final bool isFeatured;
  final double rating;
  final int reviewCount;
  final int viewCount;
  final Map<String, dynamic>? rules;
  final Map<String, dynamic>? nearbyPlaces;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PropertyModel({
    required this.id,
    required this.ownerId,
    required this.ownerName,
    this.ownerImage,
    required this.title,
    required this.description,
    required this.type,
    required this.price,
    this.priceUnit = 'month',
    required this.images,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
    this.latitude,
    this.longitude,
    required this.amenities,
    this.genderPreference = 'any',
    this.occupancyType = 'single',
    this.totalRooms = 1,
    this.availableRooms = 1,
    this.isAvailable = true,
    this.isVerified = false,
    this.isFeatured = false,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.viewCount = 0,
    this.rules,
    this.nearbyPlaces,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] ?? '',
      ownerId: json['ownerId'] ?? '',
      ownerName: json['ownerName'] ?? '',
      ownerImage: json['ownerImage'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? 'pg',
      price: (json['price'] ?? 0).toDouble(),
      priceUnit: json['priceUnit'] ?? 'month',
      images: List<String>.from(json['images'] ?? []),
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pincode: json['pincode'] ?? '',
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      amenities: List<String>.from(json['amenities'] ?? []),
      genderPreference: json['genderPreference'] ?? 'any',
      occupancyType: json['occupancyType'] ?? 'single',
      totalRooms: json['totalRooms'] ?? 1,
      availableRooms: json['availableRooms'] ?? 1,
      isAvailable: json['isAvailable'] ?? true,
      isVerified: json['isVerified'] ?? false,
      isFeatured: json['isFeatured'] ?? false,
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      viewCount: json['viewCount'] ?? 0,
      rules: json['rules'],
      nearbyPlaces: json['nearbyPlaces'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'ownerImage': ownerImage,
      'title': title,
      'description': description,
      'type': type,
      'price': price,
      'priceUnit': priceUnit,
      'images': images,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      'latitude': latitude,
      'longitude': longitude,
      'amenities': amenities,
      'genderPreference': genderPreference,
      'occupancyType': occupancyType,
      'totalRooms': totalRooms,
      'availableRooms': availableRooms,
      'isAvailable': isAvailable,
      'isVerified': isVerified,
      'isFeatured': isFeatured,
      'rating': rating,
      'reviewCount': reviewCount,
      'viewCount': viewCount,
      'rules': rules,
      'nearbyPlaces': nearbyPlaces,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  PropertyModel copyWith({
    String? id,
    String? ownerId,
    String? ownerName,
    String? ownerImage,
    String? title,
    String? description,
    String? type,
    double? price,
    String? priceUnit,
    List<String>? images,
    String? address,
    String? city,
    String? state,
    String? pincode,
    double? latitude,
    double? longitude,
    List<String>? amenities,
    String? genderPreference,
    String? occupancyType,
    int? totalRooms,
    int? availableRooms,
    bool? isAvailable,
    bool? isVerified,
    bool? isFeatured,
    double? rating,
    int? reviewCount,
    int? viewCount,
    Map<String, dynamic>? rules,
    Map<String, dynamic>? nearbyPlaces,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      ownerImage: ownerImage ?? this.ownerImage,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      price: price ?? this.price,
      priceUnit: priceUnit ?? this.priceUnit,
      images: images ?? this.images,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      amenities: amenities ?? this.amenities,
      genderPreference: genderPreference ?? this.genderPreference,
      occupancyType: occupancyType ?? this.occupancyType,
      totalRooms: totalRooms ?? this.totalRooms,
      availableRooms: availableRooms ?? this.availableRooms,
      isAvailable: isAvailable ?? this.isAvailable,
      isVerified: isVerified ?? this.isVerified,
      isFeatured: isFeatured ?? this.isFeatured,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      viewCount: viewCount ?? this.viewCount,
      rules: rules ?? this.rules,
      nearbyPlaces: nearbyPlaces ?? this.nearbyPlaces,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get thumbnailImage => images.isNotEmpty ? images.first : '';
  String get formattedPrice => '₹${price.toStringAsFixed(0)}/$priceUnit';
  String get fullAddress => '$address, $city, $state - $pincode';
}
