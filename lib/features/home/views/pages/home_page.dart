import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/views/widgets/general_button.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/carousel_widget.dart';
import 'package:news_app/features/home/views/widgets/get_recommendation_widget.dart';
import 'package:news_app/features/home/views/widgets/title_headline_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _key = GlobalKey();
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) {
        final homeCubit = HomeCubit();
        homeCubit.getRecommendationData();
        homeCubit.getTopHeadlinesData();
        return homeCubit;
      },
      child: Scaffold(
        key: _key,
        appBar: AppBar(
          leading: GeneralButton(
            icon: Icons.menu,
            onTap: () {
              _key.currentState!.openDrawer();
            },
          ),
          actions: [
            GeneralButton(
              icon: Icons.search,
              onTap: () => Navigator.pushNamed(context, AppRoutes.searchPage),
            ),
            GeneralButton(icon: Icons.notifications_none, onTap: () {}),
          ],
        ),
        drawer: Drawer(),
        body: Builder(
          builder: (context) {
            final homeCubit = BlocProvider.of<HomeCubit>(context);
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    TitleHeadlineWidget(title: 'Breaking News', onTap: () {}),
                    BlocBuilder<HomeCubit, HomeState>(
                      bloc: homeCubit,
                      buildWhen: (previous, current) =>
                          current is TopHeadlinesLoading ||
                          current is TopHeadlinesLoaded ||
                          current is TopHeadlinesError,
                      builder: (context, state) {
                        if (state is TopHeadlinesLoading) {
                          return const Center(
                            child: CircularProgressIndicator.adaptive(),
                          );
                        } else if (state is TopHeadlinesLoaded) {
                          final articles = state.articles ?? [];
                          return SizedBox(
                            height: MediaQuery.of(context).size.height * 0.28,
                            width: double.infinity,
                            child: CarouselWidget(articles: articles),
                          );
                        } else if (state is TopHeadlinesError) {
                          return Text(state.message);
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    ),
                    TitleHeadlineWidget(
                      title: 'Recommendation',
                      onTap: () {},
                    ),
                    SizedBox(height: size.height * 0.01),
                    BlocBuilder<HomeCubit, HomeState>(
                      bloc: homeCubit,
                      buildWhen: (previous, current) =>
                          current is GetRecommendationLoading ||
                          current is GetRecommendationLoaded ||
                          current is GetRecommendationError,
                      builder: (context, state) {
                        if (state is GetRecommendationLoading) {
                          return const Center(
                            child: CircularProgressIndicator.adaptive(),
                          );
                        } else if (state is GetRecommendationError) {
                          return Center(child: Text(state.message));
                        } else if (state is GetRecommendationLoaded) {
                          final articles = state.articles ?? [];
                          return GetRecommendationWidget(articles: articles);
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
