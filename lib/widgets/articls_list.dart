import 'package:app2/models/article_model.dart';
import 'package:app2/service/news_service.dart';
import 'package:app2/widgets/article_card.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticlsList extends StatefulWidget {
  const ArticlsList({super.key, required this.category});
  final String category;

  @override
  State<ArticlsList> createState() => _ArticlsListState();
}

class _ArticlsListState extends State<ArticlsList> {
  List<ArticleModel> articls = [];
  // bool isloading = false;
  NewsService newsService = NewsService();
  int currentPage = 1;
  int pageSize = 10;
  int totalResulte = 0;
  bool isLoading = false;
  bool isLoadMore = false;
  bool isHasMore = false;

  Future<void> fetchFristPage() async {
    setState(() {
      isLoading = true;
      articls.clear();
      currentPage = 1;
      isHasMore = true;
      totalResulte = 0;
    });

    final response = await newsService.getArticlsByCategory(
      widget.category,
      currentPage,
      pageSize,
    );
    setState(() {
      articls = response.articles;
      isLoading = false;
      isHasMore = articls.length < response.totalResults;
    });
  }

  /// louding after frist loud
  Future<void> fetchNextPage() async {
    if (isLoading || isLoadMore || !isHasMore) return;
    setState(() {
      isLoadMore = true;
    });
    int page = currentPage + 1;
    final response = await newsService.getArticlsByCategory(
      widget.category,
      page,
      pageSize,
    );
    setState(() {
      articls.addAll(response.articles);
      isLoadMore = false;
      isHasMore = articls.length < response.totalResults;
    });
  }

  ScrollController scrollController = ScrollController();
  void onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 300) {
      fetchNextPage();
    }
  }

  @override
  void initState() {
    fetchFristPage();
    scrollController.addListener(onScroll);
    // TODO: implement initState
    super.initState();
  }

 Future<void> openArticleLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('erorr');
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: fetchFristPage,
      child: ListView.builder(
        controller: scrollController,
        physics: AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          if (index < articls.length) {
            return InkWell(
              onTap: ()async =>openArticleLink(articls[index].url),
              child: ArticleCard(articleModel: articls[index]),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },

        itemCount: articls.length + (isHasMore ? 1 : 0),
      ),
    );
  }
}

/// max // indcator
