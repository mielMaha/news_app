import 'package:app2/models/article_model.dart';

class NewsRespons {
  int totalResults;
  List<ArticleModel> articles;

  NewsRespons({required this.totalResults, required this.articles});
  factory NewsRespons.formJason(Map<String, dynamic> json) {
    return NewsRespons(
      totalResults: json["totalResults"],
      articles: (json["articles"] as List).map((e) =>ArticleModel.fromJson(e) ,).toList(),
    );
  }
}
