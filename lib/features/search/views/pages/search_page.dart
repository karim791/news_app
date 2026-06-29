import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/core/views/widgets/result_list.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';
import 'package:news_app/features/search/cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final TextEditingController _searchController = TextEditingController();
    final searchCubit = BlocProvider.of<SearchCubit>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Search'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by Title',
                prefixIcon: Icon(Icons.search),
                suffixIcon: CircleAvatar(
                  backgroundColor: AppColors.white,
                  child: BlocBuilder<SearchCubit, SearchState>(
                    bloc: searchCubit,
                    buildWhen: (previous, current) =>
                        current is SearchLoading ||
                        current is SearchLoaded ||
                        current is SearchError,
                    builder: (context, state) {
                      if (state is SearchLoading) {
                        return IconButton(
                          onPressed: null,
                          icon: Center(
                            child: CircularProgressIndicator.adaptive(),
                          ),
                        );
                      }
                      return IconButton(
                        onPressed: () =>
                            searchCubit.getSearchData(_searchController.text),
                        icon: Icon(Icons.arrow_forward),
                      );
                    },
                  ),
                ),
                fillColor: AppColors.grey2,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                bloc: searchCubit,
                buildWhen: (previous, current) =>
                    current is SearchLoading ||
                    current is SearchLoaded ||
                    current is SearchError,
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return Center(child: CircularProgressIndicator.adaptive());
                  } else if (state is SearchLoaded) {
                    final List<Article> articles = state.articles ?? [];
                    return articles.isEmpty
                        ? Center(child: Text('No Results Found'))
                        : ListView.separated(
                            itemBuilder: (context, index) =>
                                ResultList(article: articles[index]),
                            separatorBuilder: (context, index) =>
                                SizedBox(height: size.height * 0.01),
                            itemCount: articles.length,
                          );
                  }
                  return Center(child: Text('Search with titles'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
