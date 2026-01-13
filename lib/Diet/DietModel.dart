class DietPlan {
  final String title;
  final int id;
  final String imageUrl;

  DietPlan({required this.title, required this.id, required this.imageUrl});

  factory DietPlan.fromJson(Map<String, dynamic> json) {
    return DietPlan(
      title: json['title'],
      id: json['id'],
      imageUrl: json['image'] ?? '',
    );
  }
}
