class InsuredCarModel {
  final String id;
  final String image;
  final String name;
  final int numberOfClaims;

  InsuredCarModel({
    required this.id,
    required this.image,
    required this.name,
    required this.numberOfClaims,
  });

  // From JSON (if you're fetching from an API)
  factory InsuredCarModel.fromJson(Map<String, dynamic> json) {
    return InsuredCarModel(
      id: json['id'].toString(),
      image: json['image'] ?? '',
      name: json['name'] ?? '',
      numberOfClaims: json['numberOfClaims'] ?? 0,
    );
  }

  // To JSON (if you need to send to an API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'numberOfClaims': numberOfClaims,
    };
  }
}
