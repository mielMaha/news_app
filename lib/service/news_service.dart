import 'package:app2/models/article_model.dart';
import 'package:app2/service/news_respons.dart';
import 'package:dio/dio.dart';

class NewsService {
  //https://newsapi.org/v2/top-headlines?apiKey=a62c5f7823ca46e4b26b48f0e3050572&category=sport&country=us

  Future<NewsRespons> getArticlsByCategory(
    String category,
    int page,
    int pageSize,
  ) async {
    final String domin = 'https://newsapi.org';
    final String path = '/v2';
    final String endPoint = '/top-headlines';
    final String apiKey = 'a62c5f7823ca46e4b26b48f0e3050572';
    final String url =
        '$domin$path$endPoint?apiKey=$apiKey&category=$category&country=us&page=$page&pageSize=$pageSize';

    try {
      Response response = await Dio().get(url);// json
      return NewsRespons.formJason(response.data);
    } on Exception catch (e) {
      throw Exception(e.toString());
      // TODO
    }
  }
}
