class ArticleModel {
  final String title;
  final String content;
  final String source;
  final String author;
  final String url;
  final String publishedAt;
  final String urlToImage;

  ArticleModel({
    required this.title,
    required this.content,
    required this.source,
    required this.author,
    required this.publishedAt,
    required this.urlToImage, required this.url,
  });
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json["title"] ??'no title',
      content: json["content"]??'no content',
      source: json["source"]["name"]??'no name',
      author: json["author"]??'no author',
      publishedAt: json["publishedAt"]??'no publishedAt',
      urlToImage: json["urlToImage"]??'no urlToImage', url: json["url"]??'no url',
    );
  }
}
