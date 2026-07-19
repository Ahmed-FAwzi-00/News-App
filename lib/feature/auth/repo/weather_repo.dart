import 'package:dartz/dartz.dart';
import 'package:news_app/core/helper/dio_helper.dart';
import 'package:news_app/feature/auth/model/news_model.dart';

class NewsRequest {
  Future<Either<String, WeatherResponse>> getWeather({
    required double lat,
    required double lon,
    required String appid,
  }) async {
    try {
      var result = await dio.get(
        'https://api.openweathermap.org/data/2.5/weather',
        queryParameters: {'lat': '$lat', 'lon': '$lon', 'appid': appid},
      );
      var mapResponse = result.data as Map<String, dynamic>;
      WeatherResponse weather = WeatherResponse.fromJson(mapResponse);
      return right(weather);
    } catch (e) {
      return left(handleDioException(e));
    }
  }

  Future<Either<String, List<ArticlesModel>>> getNews({
    required String? apiKey,
    required String? q,
    required String? language,
    //  required  DateTime from,
    //  DateTime to,
     String? sortBy,
     int? pageSize,
     int? page,
  }) async {
    try {
      var result = await dio.get(
        'https://newsapi.org/v2/everything',
        queryParameters: {'apiKey': apiKey, 'q': q, 'page': page, 'language': language, 'sortBy': sortBy, 'pageSize': pageSize},
      );
      var mapResponse = result.data as Map<String, dynamic>;
      NewsModel news = NewsModel.formjson(mapResponse);
      return right(news.articles ?? []);
    } catch (e) {
      return left(handleDioException(e));
    }
  }

  Future<Either<String, List<ArticlesModel>>> getTopHeader({
    required String? apiKey,
    required String? q,
    String? language,
    String? category,
    required String? country,
    int? pageSize,
    int? page,
  }) async {
    try {
      var result = await dio.get(
        'https://newsapi.org/v2/top-headlines',
        queryParameters: {
          'apiKey': apiKey,
          'q': q,
          'page': page,
          'country': country,
        },
      );
      var mapResponse = result.data as Map<String, dynamic>;
      NewsModel news = NewsModel.formjson(mapResponse);
      return right(news.articles ?? []);
    } catch (e) {
      return left(handleDioException(e));
    }
  }
}


