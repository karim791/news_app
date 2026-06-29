import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';

class ResultList extends StatelessWidget {
  final Article article;

  const ResultList({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final parseDate = DateTime.parse(
      article.publishedAt ?? DateTime.now().toString(),
    );
    final formattedDate = DateFormat.yMMMd().format(parseDate);
    return InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.detailsPage,
        arguments: article,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl:
                  article.urlToImage ??
                  'https://i0.wp.com/systass.org/wp-content/uploads/2023/11/placeholder-2-1.png',
              fit: BoxFit.cover,
              height: 120,
              width: 150,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formattedDate,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge!.copyWith(color: AppColors.grey),
                ),
                const SizedBox(height: 8),
                Text(
                  article.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  article.source?.name ?? '',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
