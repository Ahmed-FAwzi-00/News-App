import 'package:news_app/feature/auth/model/news_model.dart';

abstract class GetNewsState {}

class GetInitalNewsState extends GetNewsState {}

class GetLoadingNewsState extends GetNewsState {}

class GetSuccessNewsState extends GetNewsState {
  final List<ArticlesModel> artical;
  GetSuccessNewsState(this.artical);
}

class GetErrorNewsState extends GetNewsState {
  final String error;
  GetErrorNewsState(this.error);
}
