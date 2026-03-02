class PostModel {
  final String username;
  final String handle;
  final String? content;
  final String time;
  final List<String> postEngagmentCounter;
  final String userImageUrl;
  final String? postImageUrl;
  final String postID;

  PostModel({
    required this.username,
    required this.handle,
    this.content,
    required this.time,
    required this.postEngagmentCounter,
    required this.userImageUrl,
    this.postImageUrl,
    required this.postID,
  });
}