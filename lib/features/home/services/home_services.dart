import 'package:dio/dio.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/home/models/top_headlines_body.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';

class HomeServices {
  final aDio = Dio();

  Future<TopHeadlinesResponse> getTopHeadlines(TopHeadlinesBody body) async {
    try {
      final header = {'Authorization': 'Bearer ${AppConstants.apiKey}',};
      final response = await aDio.get(
        '${AppConstants.baseUrl}${AppConstants.topHeadlines}',
        queryParameters: body.toMap(),
        options: Options(headers: header),
      );
      if (response.statusCode == 200) {
        return TopHeadlinesResponse.fromMap(response.data);
      } else {
        throw Exception('Failed to oad top headlines');
      }
    } catch (e) {
      rethrow;
    }
  }
}
