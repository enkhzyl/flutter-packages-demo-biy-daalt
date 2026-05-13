// http багцаар API-гаас татсан өгөгдөлд зориулсан Dart модель.
// JSON → Dart object хөрвүүлэх үүрэгтэй.
class Post {
  final int userId; // Хэрэглэгчийн ID
  final int id;     // Бичлэгийн ID
  final String title; // Бичлэгийн гарчиг
  final String body;  // Бичлэгийн агуулга

  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  // JSON Map-аас Dart object үүсгэх factory constructor
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  // Dart object-ийг JSON Map болгон хөрвүүлэх
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }
}
