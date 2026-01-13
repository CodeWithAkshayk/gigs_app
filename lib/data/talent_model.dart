class Talent {
  final String name;
  final String imageUrl;
  final String experience;
  final double rating;

  Talent({
    required this.name,
    required this.imageUrl,
    required this.experience,
    required this.rating,
  });

  factory Talent.fromJson(Map<String, dynamic> json) {
    return Talent(
      name: '${json['firstName']} ${json['lastName']}',
      imageUrl: json['image'],
      experience:
          'Exp. - ${(json['age'] % 5) + 1} years', // Mocking exp from age
      rating: 3.0 + (json['id'] % 3) / 2, // Mocking rating
    );
  }
}
