import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:news_c16/core/utils/context_extentions.dart';
import 'package:news_c16/core/utils/white_space_utils.dart';
import 'package:news_c16/models/articles_response.dart';

import '../../api/api_manager.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/home";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsetsDirectional.symmetric(vertical: 80),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary
              ),
                child: Text("News App",style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.surface
                ),)),
            16.spaceVertical,
            Row(
              children: [
                Icon(EvaIcons.home_outline,color: context.colors.primary,)
              ],
            )
          ],
        ),
      ),
      appBar: AppBar(),
    );
  }
}
