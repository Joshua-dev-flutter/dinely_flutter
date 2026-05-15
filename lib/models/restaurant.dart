class Restaurant {
  final String name;
  final String image;
  final List<String> items;
  final String minOrder;

  Restaurant({
    required this.name,
    required this.image,
    required this.items,
    required this.minOrder,
  });

  factory Restaurant.fromJson(
    Map<String, dynamic> json,
  ) {
    return Restaurant(
      name: json['placeName'],
      image: json['placeImage'],
      items: List<String>.from(
        json['placeItems'],
      ),
      minOrder: json['minOrder']
          .toString(),
    );
  }
}
