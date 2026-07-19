import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/auth/repo/weather_repo.dart';
import 'package:news_app/feature/presentation/cubit/get_highight_cubit/get_hiLi_state.dart';

class GetHighLCubit extends Cubit<GetHighLState> {
  GetHighLCubit() : super(GetHighLInitalState());
  // ignore: strict_top_level_inference
  static GetHighLCubit get(context) => BlocProvider.of(context);

  NewsRequest repo = NewsRequest();
  final apiKey = "836086f05b344448a16dd41ee51c6320";
  // ignore: strict_top_level_inference
  fetch() async {
    emit(GetHighLLoadingState());
    var result = await repo.getTopHeader(
      apiKey: apiKey,
      q: "q",
      country: "us",
      page: 1,
      
    );

    result.fold(
      (error) => emit(GetHighLErrorState(error)),
      (artical) => emit(GetHighLSuccessState(artical)),
    );
  }
}
