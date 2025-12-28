class Property {
  final String id;
  final String title;
  final String description;
  final double price;
  final String location;
  final String type; // 'House', 'Apartment', 'Duplex', etc.
  final int bedrooms;
  final int bathrooms;
  final double? area; // in square meters
  final List<String> images;
  final List<String> amenities;
  final String ownerName;
  final String ownerPhone;
  final String ownerWhatsApp;
  final DateTime datePosted;
  final bool isAvailable;
  final String? address;
  final double? latitude;
  final double? longitude;

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.type,
    required this.bedrooms,
    required this.bathrooms,
    this.area,
    required this.images,
    required this.amenities,
    required this.ownerName,
    required this.ownerPhone,
    required this.ownerWhatsApp,
    required this.datePosted,
    this.isAvailable = true,
    this.address,
    this.latitude,
    this.longitude,
  });

  // Convert Property to Map (for Firebase/storage)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'location': location,
      'type': type,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'images': images,
      'amenities': amenities,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
      'ownerWhatsApp': ownerWhatsApp,
      'datePosted': datePosted.toIso8601String(),
      'isAvailable': isAvailable,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // Create Property from Map (from Firebase/storage)
  factory Property.fromMap(Map<String, dynamic> map) {
    return Property(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      location: map['location'] ?? '',
      type: map['type'] ?? '',
      bedrooms: map['bedrooms'] ?? 0,
      bathrooms: map['bathrooms'] ?? 0,
      area: map['area']?.toDouble(),
      images: List<String>.from(map['images'] ?? []),
      amenities: List<String>.from(map['amenities'] ?? []),
      ownerName: map['ownerName'] ?? '',
      ownerPhone: map['ownerPhone'] ?? '',
      ownerWhatsApp: map['ownerWhatsApp'] ?? '',
      datePosted: DateTime.parse(map['datePosted']),
      isAvailable: map['isAvailable'] ?? true,
      address: map['address'],
      latitude: map['latitude']?.toDouble(),
      longitude: map['longitude']?.toDouble(),
    );
  }

  // Create a copy of Property with some fields changed
  Property copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    String? location,
    String? type,
    int? bedrooms,
    int? bathrooms,
    double? area,
    List<String>? images,
    List<String>? amenities,
    String? ownerName,
    String? ownerPhone,
    String? ownerWhatsApp,
    DateTime? datePosted,
    bool? isAvailable,
    String? address,
    double? latitude,
    double? longitude,
  }) {
    return Property(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      location: location ?? this.location,
      type: type ?? this.type,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      area: area ?? this.area,
      images: images ?? this.images,
      amenities: amenities ?? this.amenities,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      ownerWhatsApp: ownerWhatsApp ?? this.ownerWhatsApp,
      datePosted: datePosted ?? this.datePosted,
      isAvailable: isAvailable ?? this.isAvailable,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}