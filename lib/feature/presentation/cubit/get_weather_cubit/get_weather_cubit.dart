import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/auth/repo/weather_repo.dart';
import 'package:news_app/feature/presentation/cubit/get_weather_cubit/get_weather_state.dart';

class GetWeatherCubit extends Cubit<GetWeatherState> {
  GetWeatherCubit() : super(GetInitalWeatherState());
  // ignore: strict_top_level_inference
  static GetWeatherCubit get(context) => BlocProvider.of(context);

 NewsRequest repo = NewsRequest();
   final apiKey = "39ef56aa87e0f9d833e66cd9111de959";
  // ignore: strict_top_level_inference
  fetch() async {
    emit(GetLoadingWeatherState());
    var result = await repo.getWeather(appid: apiKey, lat: 30.5877893, lon: 31.4798788);

    result.fold(
      (error) => emit(GetErrorWeatherState(error))
      ,
       (weather) => emit(GetSuccessWeatherState(weather))
       );
  }
}
