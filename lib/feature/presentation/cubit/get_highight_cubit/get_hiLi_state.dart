
import 'package:news_app/feature/auth/model/news_model.dart';

abstract class GetHighLState {}

class GetHighLInitalState extends GetHighLState {}

class GetHighLLoadingState extends GetHighLState {}

class GetHighLSuccessState extends GetHighLState {
  final List<ArticlesModel> artical;
  GetHighLSuccessState(this.artical);
}

class GetHighLErrorState extends GetHighLState {
  final String error;
  GetHighLErrorState(this.error);
}
