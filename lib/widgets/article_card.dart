import 'package:app2/models/article_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.articleModel});
  final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    // uri
    final hasValidPath =
        articleModel.urlToImage.isNotEmpty &&
        articleModel.urlToImage != 'no urlToImage' &&
        Uri.tryParse(articleModel.urlToImage)?.hasAbsolutePath  ==true;
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          /// imge /// no image
          hasValidPath ?CachedNetworkImage(imageUrl: articleModel.urlToImage,
          width: 200,
          fit:BoxFit.cover ,
          placeholder: (context, url) => CircularProgressIndicator() ,
          errorWidget: (context, url, error) => Image.asset('assets/no_image.jpg'),

          ):Image.asset('assets/no_image.jpg'),
          Text(
            articleModel.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.black,
            ),
          ),
          Text(
            maxLines: 2,

            articleModel.content,
            style: TextStyle(
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          Text(
            articleModel.author,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
