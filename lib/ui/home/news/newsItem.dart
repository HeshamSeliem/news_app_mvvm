import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app2/models/news_model.dart';
import 'package:news_app2/utils/app_colors.dart';
import 'package:news_app2/utils/app_styles.dart';
import 'package:timeago/timeago.dart' as timeago;

class Newsitem extends StatelessWidget {
  Newsitem({super.key, required this.news});
  ArticleModel news;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: height * .02,
        horizontal: width * .03,
      ),
      padding: EdgeInsets.symmetric(
        vertical: height * .02,
        horizontal: width * .03,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Theme.of(context).primaryColor, width: 2),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(25),
            child: CachedNetworkImage(
              imageUrl: news.urlToImage ?? "",
              placeholder: (context, url) => CircularProgressIndicator(color: AppColors.blueColor,),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
          SizedBox(height: height * .02),
          Text(
            news.title ?? "unKnown title",
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          SizedBox(height: height * .02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Text(
                  "By : ${news.author ?? "unKnown auther"}",
                  style: AppStyles.medium12grey,
                ),
              ),
            Expanded(
              child: Text(
                news.publishedAt != null
                    ? timeago.format(
                        DateTime.parse(news.publishedAt!),
                      )
                    : "Unknown date",
                style: AppStyles.medium12grey,
              ),
            ),
            ],
          ),
        ],
      ),
    );
  }
}
