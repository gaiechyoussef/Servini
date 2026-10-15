class StoreDetailsEntity {
  final String? id;
  final String? storeName;
  final String? category;
  final String? description;
  final String? email;
  final String? phoneNumber;
  final String? address;
  final String? city;
  final String? state;
  final String? zipCode;
  final SocialMediaEntity? socialMedia;

  StoreDetailsEntity({
    this.id,
    this.storeName,
    this.category,
    this.description,
    this.email,
    this.phoneNumber,
    this.address,
    this.city,
    this.state,
    this.zipCode,
    this.socialMedia,
  });

  factory StoreDetailsEntity.fromJson(Map<String, dynamic> json) {
    return StoreDetailsEntity(
      id: json['id'] as String?,
      storeName: json['storeName'] as String?,
      category: json['category'] as String?,
      description: json['description'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      address: json['address'] as String?,
      city: json['businessCity'] as String?,
      state: json['businessCountry'] as String?,
      zipCode: json['businessZipCode'] as String?,
      socialMedia: json['socialMedia'] != null
          ? SocialMediaEntity.fromJson(
              json['socialMedia'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'storeName': storeName,
      'category': category,
      'description': description,
      'email': email,
      'phoneNumber': phoneNumber,
      'address': address,
      'businessCity': city,
      'businessCountry': state,
      'businessZipCode': zipCode,
      'socialMedia': socialMedia?.toJson(),
    };
  }
}

class SocialMediaEntity {
  final String? youtubeUrl;
  final String? twitterUrl;
  final String? instagramUrl;
  final String? facebookUrl;

  SocialMediaEntity({
    this.youtubeUrl,
    this.twitterUrl,
    this.instagramUrl,
    this.facebookUrl,
  });

  factory SocialMediaEntity.fromJson(Map<String, dynamic> json) {
    return SocialMediaEntity(
      youtubeUrl: json['youtubeUrl'] as String?,
      twitterUrl: json['twitterUrl'] as String?,
      instagramUrl: json['instagramUrl'] as String?,
      facebookUrl: json['facebookUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'youtubeUrl': youtubeUrl,
      'twitterUrl': twitterUrl,
      'instagramUrl': instagramUrl,
      'facebookUrl': facebookUrl,
    };
  }
}
