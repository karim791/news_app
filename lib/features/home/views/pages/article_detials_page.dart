import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/core/views/widgets/general_button.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';

class ArticleDetialsPage extends StatelessWidget {
  final Article article;
  const ArticleDetialsPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final parseDate = DateTime.parse(
      article.publishedAt ?? DateTime.now().toString(),
    );
    final publishedDate = DateFormat.yMMMd().format(parseDate);
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          CachedNetworkImage(
            imageUrl:
                article.urlToImage ??
                'https://i0.wp.com/systass.org/wp-content/uploads/2023/11/placeholder-2-1.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: size.height * 0.5,
          ),
          Container(
            height: size.height * 0.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.black.withOpacity(0.1),
                  AppColors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),
          Positioned(
            top: size.height * 0.04,
            right: size.width * .01,
            left: size.width * .01,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GeneralButton(
                  icon: Icons.arrow_back,
                  onTap: () => Navigator.pop(context),
                ),
                Row(
                  children: [
                    GeneralButton(icon: Icons.favorite_border, onTap: () {}),
                    GeneralButton(icon: Icons.share, onTap: () {}),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text(
                            'General',
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        article.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        '${article.source?.name ?? ''} . $publishedDate',
                        style: const TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: size.height * 0.02),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(26),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                backgroundImage: CachedNetworkImageProvider(
                                  article.urlToImage ??
                                      'https://i0.wp.com/systass.org/wp-content/uploads/2023/11/placeholder-2-1.png',
                                ),
                              ),
                              SizedBox(width: size.width * 0.02),
                              Text(
                                article.source?.name ?? '',
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(height: size.height * 0.02),
                          Text(
                            '${article.content}'
                            '${article.content}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
