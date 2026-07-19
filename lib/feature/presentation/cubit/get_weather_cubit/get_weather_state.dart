import 'package:news_app/feature/auth/model/news_model.dart';

abstract class GetWeatherState {}

class GetInitalWeatherState extends GetWeatherState {}

class GetLoadingWeatherState extends GetWeatherState {}

class GetSuccessWeatherState extends GetWeatherState {
  final WeatherResponse weather;
  GetSuccessWeatherState(this.weather);
}

class GetErrorWeatherState extends GetWeatherState {
  final String error;
  GetErrorWeatherState(this.error);
}
