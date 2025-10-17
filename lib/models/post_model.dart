import 'package:flutter_task_social_media/models/user_model.dart';

class Post {
  final int? id;
  final String title;
  final String body;
  final int userId;
  final List<String> tags;
  final int reactions;

  // For backward compatibility with existing UI
  String get imageUrl => 'assets/images/post${(id ?? 0) % 6}.jpg';
  String get location => 'Location ${(id ?? 0) % 10}';
  int get likes => reactions;
  int get comments => (id ?? 0) % 50; // Mock comments count

  // Create a mock author since we don't have full user data
  User get author => User(
    id: userId,
    username: 'user$userId',
    image: 'assets/images/user${userId % 7}.jpg',
    firstName: 'User',
    lastName: '$userId',
  );

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
    required this.tags,
    required this.reactions,
  });

  // Factory constructor to create Post from JSON
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      userId: json['userId'] is int ? json['userId'] as int : int.tryParse(json['userId'].toString()) ?? 0,
      tags: (json['tags'] as List<dynamic>?)?.map((tag) => tag.toString()).toList() ?? [],
      reactions: json['reactions'] is int ? json['reactions'] as int : int.tryParse(json['reactions'].toString()) ?? 0,
    );
  }

  // Convert Post to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userId': userId,
      'tags': tags,
      'reactions': reactions,
    };
  }
}
