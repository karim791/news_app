import 'package:flutter/material.dart';
import 'package:news_app/core/views/widgets/result_list.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';

class GetRecommendationWidget extends StatelessWidget {
  final List<Article> articles;
  const GetRecommendationWidget({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => ResultList(article: articles[index]),
      separatorBuilder: (context, index) =>
          SizedBox(height: size.height * 0.01),
      itemCount: articles.length,
    );
  }
}
