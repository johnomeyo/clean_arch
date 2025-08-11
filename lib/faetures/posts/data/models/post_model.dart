class Post {
  final String? id; // Unique ID from the API
  final String title;
  final String body;

  Post({
    this.id,
    required this.title,
    required this.body,
  });

  // Factory constructor to create a Post from a JSON map (API response)
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['_id'] as String?,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  // Method to convert the Post object to a JSON map for API requests
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
    };
  }
}