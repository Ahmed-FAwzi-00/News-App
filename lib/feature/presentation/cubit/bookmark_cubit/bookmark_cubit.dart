import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/auth/model/news_model.dart';
import 'package:news_app/feature/presentation/cubit/bookmark_cubit/bookmark_state.dart';

class BookmarkCubit extends Cubit<BookmarkState> {
  BookmarkCubit() : super(BookmarkInitial());

  final List<ArticlesModel> bookmarks = [];

  void toggleBookmark(ArticlesModel article) {
    if (bookmarks.contains(article)) {
      bookmarks.remove(article);
    } else {
      bookmarks.add(article);
    }

    emit(BookmarkUpdated( List.from(bookmarks)));
  }
}