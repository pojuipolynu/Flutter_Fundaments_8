class CommentModel {
  final String username;
  final String handle;
  final String content;
  final String postID;

  const CommentModel({
    required this.username,
    required this.handle,
    required this.content,
    required this.postID,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      username: json['name'] as String,
      handle: json['email'] as String,
      content: json['body'] as String,
      postID: json['postId'].toString(),
    );
  }
}