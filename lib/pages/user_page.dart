import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';
import 'package:bluesky/constants/text_styles.dart';
import 'package:bluesky/providers/theme_provider.dart';
import 'package:bluesky/providers/publication_provider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:bluesky/data/comment_model.dart';
import 'package:bluesky/data/json_parser.dart';
import 'package:bluesky/widgets/publication.dart';

class UserPage extends StatefulWidget {
  final String userImageUrl;
  final String username;

  const UserPage({
    super.key,
    required this.userImageUrl,
    required this.username,
  });

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final http.Client _client = http.Client();
  late Future<CommentModel> _userComment;

  @override
  void initState() {
    super.initState();
    _userComment = fetchComment(_client).then((comment) {
      debugPrint('Data loaded: ${comment.username}');
      return comment;
    }).catchError((error) {
      debugPrint('Error occurred: $error');
      throw error;
    });
  }

  @override
  void dispose() {
    _client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final likes = Provider.of<PublicationProvider>(context).totalLikes;
    final themeMode = Provider.of<ThemeProvider>(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(widget.userImageUrl)
          ),
          GlobalDimensions().smallGap,
          Text(
            widget.username,
            style: TextStyle(
              fontSize: GlobalTextStyles.titleFontSize,
              color: themeMode.textColour,
            ),
          ),
          Text("Вподобано постів: $likes", style: themeMode.simpleStyle),
          GlobalDimensions().bigGap,
          FutureBuilder<CommentModel>(
            future: _userComment,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(child: Text('An error has occurred!'));
              } else if (snapshot.hasData) {
                return PostWidget(
                  username: snapshot.data!.username,
                  handle: snapshot.data!.handle,
                  time: '--',
                  content: snapshot.data!.content,
                  postEngagmentCounter: const ['0', '0', '0'],
                  userImageUrl: widget.userImageUrl,
                  postID: snapshot.data!.postID,
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        ],
      ),
    );
  }
}