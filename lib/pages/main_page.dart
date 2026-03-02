import 'package:bluesky/data/post_model.dart';
import 'package:flutter/material.dart';
import 'package:bluesky/widgets/main_app_bar.dart';
import 'package:bluesky/widgets/main_app_drawer.dart';

import 'package:bluesky/widgets/standart_nav_bar.dart';

import 'package:bluesky/pages/post_page.dart';
import 'package:bluesky/pages/user_page.dart';

import 'package:bluesky/data/mock_new_publication.dart';
import 'package:bluesky/data/mock_posts.dart';
import 'package:bluesky/data/mock_user.dart';

import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';


class BlueskyHome extends StatefulWidget {
  const BlueskyHome({super.key});

  @override
  State<BlueskyHome> createState() => BlueskyHomeState();
}

class BlueskyHomeState extends State<BlueskyHome> {
  final ScrollController scrollController = ScrollController();
  late List<PostModel> publicationsList;

  int selectedPage = 0;

  @override
  void initState() {
    super.initState();
    publicationsList = List.from(mockPublication);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void addNewPublication() {
    setState(() {
      publicationsList.insert(0, newPublication);
    });

    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: _UserDrawer(),
      body: IndexedStack(
        index: selectedPage,
        children: [
          PostPage(
            scrollController: scrollController,
            publicationsList: publicationsList,
          ),
          UserPage(
            userImageUrl: mainUser.userImageUrl,
            username: mainUser.username,
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,

      floatingActionButton: selectedPage == 0
          ? AddPublication(onPressed: addNewPublication)
          : null,

      bottomNavigationBar: StandartNavBar(
        currentIndex: selectedPage,
        onTap: (index) => setState(() => selectedPage = index),
      ),
    );
  }
}

class _UserDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomAppDrawer(
      username: mainUser.username,
      handle: mainUser.handle,
      userImageUrl: mainUser.userImageUrl,
      userSubscriptions: mainUser.userSubscriptions,
    );
  }
}

class AddPublication extends StatelessWidget {
  final VoidCallback onPressed;

  const AddPublication({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);
    return FloatingActionButton(
      backgroundColor: themeMode.primaryColour,
      onPressed: onPressed,
      child: Icon(
        Icons.plus_one_rounded,
        color: themeMode.secondaryColour,
      ),
    );
  }
}
