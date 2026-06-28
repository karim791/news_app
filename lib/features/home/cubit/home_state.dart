part of 'home_cubit.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {}

final class TopHeadlinesLoading extends HomeState {}

final class TopHeadlinesLoaded extends HomeState {
  final List<Article>? articles;
  const TopHeadlinesLoaded(this.articles);
}

final class TopHeadlinesError extends HomeState {
  final String message;
  const TopHeadlinesError(this.message);
}

final class GetRecommendationLoading extends HomeState {}

final class GetRecommendationLoaded extends HomeState {
  final List<Article>? articles;
  const GetRecommendationLoaded(this.articles);
}

final class GetRecommendationError extends HomeState {
  final String message;
  const GetRecommendationError(this.message);
}
