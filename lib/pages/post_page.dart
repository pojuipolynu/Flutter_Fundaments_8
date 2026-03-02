import 'package:flutter/material.dart';
import 'package:bluesky/widgets/publication.dart';
import 'package:bluesky/data/post_model.dart';

class PostPage extends StatelessWidget {
  final ScrollController scrollController;
  final List<PostModel> publicationsList;

  const PostPage({
    super.key,
    required this.scrollController,
    required this.publicationsList,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      itemCount: publicationsList.length,
      itemBuilder: (context, index) {
        final publication = publicationsList[index];
        return PostWidget(
          username: publication.username,
          handle: publication.handle,
          time: publication.time,
          content: publication.content,
          postEngagmentCounter: publication.postEngagmentCounter,
          userImageUrl: publication.userImageUrl,
          postImageUrl: publication.postImageUrl,
          postID: publication.postID,
        );
      },
    );
  }
}
