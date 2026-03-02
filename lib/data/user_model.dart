class UserModel {
  final String username;
  final String handle;
  final List<String> userSubscriptions;
  final String userImageUrl;

  UserModel({
    required this.username,
    required this.handle,
    required this.userSubscriptions,
    required this.userImageUrl,
  });
}