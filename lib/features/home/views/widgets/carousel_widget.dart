import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';

class CarouselWidget extends StatefulWidget {
  final List<Article> articles;
  const CarouselWidget({super.key, required this.articles});

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _current = 0;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final List<Widget> imageSliders = widget.articles.map((article) {
      final parseDate = DateTime.parse(
        article.publishedAt ?? DateTime.now().toString(),
      );
      final publishedDate = DateFormat.yMMMd().format(parseDate);
      return InkWell(
        onTap:()=>Navigator.pushNamed(context, AppRoutes.detailsPage,arguments: article) ,
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          child: Stack(
            children: <Widget>[
              CachedNetworkImage(
                imageUrl:
                    article.urlToImage ??
                    'https://i0.wp.com/systass.org/wp-content/uploads/2023/11/placeholder-2-1.png',
                fit: BoxFit.cover,
                width: double.infinity,
                height: size.height * 0.28,
                errorWidget: (context, url, error) {
                  return Center(child: Icon(Icons.error));
                },
              ),
              Positioned(
                bottom: 0.0,
                left: 0.0,
                right: 0.0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.fromARGB(200, 0, 0, 0),
                        Color.fromARGB(0, 0, 0, 0),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${article.source?.name ?? ''} . $publishedDate',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        article.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
    return Column(
      children: [
        Expanded(
          child: CarouselSlider(
            items: imageSliders,
            carouselController: _controller,
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 2.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.articles.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: _current == entry.key ? 20.0 : 12.0,
                  height: 12.0,
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  decoration: BoxDecoration(
                    borderRadius: _current == entry.key
                        ? BorderRadius.circular(8)
                        : null,
                    shape: _current == entry.key
                        ? BoxShape.rectangle
                        : BoxShape.circle,
                    color: _current == entry.key
                        ? AppColors.primary
                        : AppColors.grey,
                    // ( _current == entry.key
                    //         ? Colors.white
                    //         : AppColors.primary)
                    //     .withValues(alpha: _current == entry.key ? 0.9 : 0.4),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
