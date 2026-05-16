import 'package:app2/widgets/article_card.dart';
import 'package:app2/widgets/articls_list.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('News App'),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.sports), text: 'sports'),
              Tab(icon: Icon(Icons.science), text: 'science'),
              Tab(icon: Icon(Icons.business), text: 'business'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ArticlsList(category: 'sports'),
            ArticlsList(category: 'science'),
              ArticlsList(category: 'business'),
          ],
        ),
      ),
    );
  }
}
