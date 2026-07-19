import 'package:news_app/feature/auth/model/news_model.dart';

abstract class BookmarkState {}

class BookmarkInitial extends BookmarkState {}

class BookmarkUpdated extends BookmarkState {
  final List<ArticlesModel> bookmarks;

  BookmarkUpdated(this.bookmarks);
}