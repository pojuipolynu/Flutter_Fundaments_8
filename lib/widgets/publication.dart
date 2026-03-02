import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';
import 'package:bluesky/constants/text_styles.dart';
import 'package:bluesky/constants/routing.dart';
import 'package:bluesky/pages/hero_profile_page.dart';

import 'package:bluesky/providers/publication_provider.dart';
import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';

import 'package:bluesky/widgets/dialogue_option.dart';

class PostWidget extends StatelessWidget {
  final String username;
  final String handle;
  final String? content;
  final String time;
  final List<String> postEngagmentCounter;
  final String userImageUrl;
  final String? postImageUrl;
  final String postID;

  const PostWidget({
    super.key,
    required this.username,
    required this.handle,
    this.content,
    required this.time,
    required this.postEngagmentCounter,
    required this.userImageUrl,
    this.postImageUrl,
    required this.postID,
  });

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: themeMode.shadowTheme,
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: GlobalDimensions.paddingMiddle,
          horizontal: GlobalDimensions.borderMargin,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //АВАТАР|HERO
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(
                      username: username,
                      handle: handle,
                      userImageUrl: userImageUrl,
                      time: time,
                    ),
                  ),
                );
              },
              child: Hero(
                tag: userImageUrl + time,
                child: CircleAvatar(
                  radius: GlobalDimensions.userImgSize,
                  backgroundColor: themeMode.primaryColour,
                  backgroundImage: NetworkImage(userImageUrl),
                ),
              ),
            ),
            const SizedBox(width: GlobalDimensions.paddingMiddle),

            //АВАТАР|HERO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //ВЕРХНЯ ЧАСТИНА ПОСТУ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "$username ",
                                style: themeMode.boldStyle,
                              ),
                              TextSpan(
                                text: handle,
                                style: themeMode.simpleStyle,
                              ),
                            ],
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),

                      Text(time, style: themeMode.simpleStyle),
                    ],
                  ),
                  //ВЕРХНЯ ЧАСТИНА ПОСТУ

                  //КОНТЕНТ ПОСТУ
                  if (content != null && content!.isNotEmpty) ...[
                    Text(
                      content!,
                      style: TextStyle(
                        fontSize: GlobalTextStyles.postFontSize,
                        color: themeMode.textColour,
                      ),
                    ),
                  ],

                  if (postImageUrl != null) ...[
                    GlobalDimensions().smallGap,
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        postImageUrl!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox.shrink(),
                      ),
                    ),
                  ],

                  //КОНТЕНТ ПОСТУ
                  GlobalDimensions().smallGap,

                  //НИЖНІ ІКОНКИ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final bool? result = await Navigator.push<bool>(
                            context,
                            PageRouteBuilder(
                              opaque: false,
                              pageBuilder: (_, __, ___) => DialogueBlock(author: username),
                            ),
                          );

                          if (result != null && context.mounted) {
                            Navigator.pushNamed(
                              context,
                              AppPages.commentResult.path,
                              arguments: result,
                            );
                          }
                        },
                        child: IconWithCounter(
                          icon: Icons.chat_bubble_outline,
                          count: postEngagmentCounter[0],
                        ),
                      ),
                      IconWithCounter(
                        icon: Icons.repeat_rounded,
                        count: postEngagmentCounter[1],
                      ),

                      Consumer<PublicationProvider>(
                        builder: (context, postProvider, child) {
                          bool isLiked = postProvider.isPostLiked(postID);

                          return GestureDetector(
                            onTap: () {
                              Provider.of<PublicationProvider>(
                                context,
                                listen: false,
                              ).toggleLike(postID);
                            },
                            child: IconWithCounter(
                              icon: isLiked
                                  ? Icons.favorite
                                  : Icons.favorite_outline_rounded,
                              count: postProvider.getLikeCount(
                                postID,
                                postEngagmentCounter[2],
                              ),
                            ),
                          );
                        },
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FunctionalityIcons(
                            icon: Icons.bookmark_border_rounded,
                          ),
                          FunctionalityIcons(icon: Icons.reply_rounded),
                          FunctionalityIcons(icon: Icons.more_horiz_rounded),
                        ],
                      ),
                    ],
                  ),

                  //НИЖНІ ІКОНКИ
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//ІКОНКИ БЕЗ КАУНТЕРА
class FunctionalityIcons extends StatelessWidget {
  final IconData icon;

  const FunctionalityIcons({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: GlobalDimensions.iconsSidePadding,
      ),
      child: Icon(
        icon,
        size: GlobalDimensions.iconsImgSize,
        color: themeMode.navIconColour,
      ),
    );
  }
}

//ІКОНКИ З КАУНТЕРОМ
class IconWithCounter extends StatelessWidget {
  final IconData icon;
  final String count;

  const IconWithCounter({super.key, required this.icon, required this.count});

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);
    return Row(
      children: [
        FunctionalityIcons(icon: icon),
        const SizedBox(width: 4),
        Text(
          count,
          style: TextStyle(
            color: themeMode.navIconColour,
            fontSize: GlobalTextStyles.iconsCountersFontSize,
          ),
        ),
      ],
    );
  }
}
