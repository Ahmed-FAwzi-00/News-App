import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/auth/model/news_model.dart';
import 'bookmark_state.dart';

class BookmarkCubit extends Cubit<BookmarkState> {
  BookmarkCubit() : super(BookmarkInitial());

  static BookmarkCubit get(context) => BlocProvider.of(context);

  final List<ArticlesModel> _bookmarks = [];

  List<ArticlesModel> get bookmarks => _bookmarks;

  void toggleBookmark(ArticlesModel article) {
    final index = _bookmarks.indexWhere((e) => e.url == article.url);

    if (index != -1) {
      _bookmarks.removeAt(index);
    } else {
      _bookmarks.add(article);
    }

    emit(BookmarkUpdated(List.from(_bookmarks)));
  }

  bool isBookmarked(ArticlesModel article) {
    return _bookmarks.any((e) => e.url == article.url);
  }
}