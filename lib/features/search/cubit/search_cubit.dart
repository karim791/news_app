import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';
import 'package:news_app/features/search/models/search_body.dart';
import 'package:news_app/features/search/services/search_services.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  final searchServices = SearchServices();

  Future<void> getSearchData(String q) async {
    emit(SearchLoading());
    try {
      final body = SearchBody(q: q, pageSize: 15, page: 2);
      final response = await searchServices.getSearchData(body);
      emit(SearchLoaded(articles: response.articles));
    } catch (e) {
      SearchError(e.toString());
    }
  }
}
