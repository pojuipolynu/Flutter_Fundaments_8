import 'package:flutter/material.dart';

class PublicationProvider extends ChangeNotifier {
  final Map<String, bool> likedPosts = {};

  int get totalLikes => likedPosts.length;

  bool isPostLiked(String postId) => likedPosts[postId] ?? false;

  void toggleLike(String postId) {
    if (isPostLiked(postId)){
      likedPosts.remove(postId);
    }
    else{
      likedPosts[postId] = true;
    }
    notifyListeners();
  }

  String getLikeCount(String postId, String initialCount) {
    int count = int.tryParse(initialCount) ?? 0;
    return isPostLiked(postId) ? (count + 1).toString() : count.toString();
  }
}
