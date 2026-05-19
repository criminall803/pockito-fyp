class PostModel {

  final String id;
  final String userId;
  final String caption;
  final String imageUrl;
  final int likesCount;
  final DateTime createdAt;

  PostModel({

    required this.id,
    required this.userId,
    required this.caption,
    required this.imageUrl,
    required this.likesCount,
    required this.createdAt,
  });

  factory PostModel.fromJson(
      Map<String, dynamic> json) {

    return PostModel(

      id: json['id'],

      userId: json['user_id'],

      caption: json['caption'],

      imageUrl: json['image_url'],

      likesCount:
      json['likes_count'] ?? 0,

      createdAt:
      DateTime.parse(
        json['created_at'],
      ),
    );
  }
}