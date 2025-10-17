class Comment {
  final int id;
  final String body;
  final int postId;
  final int userId;
  final String username;
  final String email;

  Comment({
    required this.id,
    required this.body,
    required this.postId,
    required this.userId,
    required this.username,
    required this.email,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id'].toString()) ?? 0,
      body: json['body']?.toString() ?? '',
      postId: json['postId'] is int ? json['postId'] as int : int.tryParse(json['postId'].toString()) ?? 0,
      userId: json['user']?['id'] is int ? json['user']['id'] as int : int.tryParse(json['user']['id'].toString()) ?? 0,
      username: json['user']?['username']?.toString() ?? '',
      email: json['user']?['email']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'body': body,
      'postId': postId,
      'user': {
        'id': userId,
        'username': username,
        'email': email,
      },
    };
  }
}