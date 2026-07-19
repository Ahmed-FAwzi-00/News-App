import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/auth/repo/weather_repo.dart';
import 'package:news_app/feature/presentation/cubit/get_articals_cubit/get_art_state.dart';

class GetNewsCubit extends Cubit<GetNewsState> {
  GetNewsCubit() : super(GetInitalNewsState());
  // ignore: strict_top_level_inference
  static GetNewsCubit get(context) => BlocProvider.of(context);

  NewsRequest repo = NewsRequest();
  final apiKey = "836086f05b344448a16dd41ee51c6320";
  // ignore: strict_top_level_inference
  fetch() async {
    emit(GetLoadingNewsState());
    var result = await repo.getTopHeader(
      apiKey: apiKey,
      q: "q",
      country: "us",
      page: 1,
      pageSize: 10,
      
    );

    result.fold(
      (error) => emit(GetErrorNewsState(error)),
      (artical) => emit(GetSuccessNewsState(artical)),
    );
  }
}
