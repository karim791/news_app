import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/models/top_headlines_body.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';
import 'package:news_app/features/home/services/home_services.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final homeServices = HomeServices();

  Future<void> getTopHeadlinesData() async {
    emit(TopHeadlinesLoading());
    try {
      final body = TopHeadlinesBody(category: 'sport', page: 1, pageSize: 7);
      final result = await homeServices.getTopHeadlines(body);

      emit(TopHeadlinesLoaded(result.articles));
    } catch (e) {
      emit(TopHeadlinesError(e.toString()));
    }
  }

  Future<void> getRecommendationData() async {
    emit(GetRecommendationLoading());
    try {
      final body = TopHeadlinesBody( page: 1, pageSize: 15);
      final result = await homeServices.getTopHeadlines(body);

      emit(GetRecommendationLoaded(result.articles));
    } catch (e) {
      emit(GetRecommendationError(e.toString()));
    }
  }
}
