import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/feature/presentation/cubit/bookmark_cubit/bookmark_cubit.dart';
import 'package:news_app/feature/presentation/cubit/bookmark_cubit/bookmark_state.dart';
import 'package:news_app/feature/presentation/view/explor_view.dart';

class BookmarkView extends StatelessWidget {
  const BookmarkView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookmarkCubit, BookmarkState>(
      builder: (context, state) {
        if (state is BookmarkUpdated) {
          final bookmarks = state.bookmarks;
          if (bookmarks.isEmpty) {
            return const Center(child: Text("No bookmarks yet"));
          }

          return Padding(
            padding: REdgeInsets.all(12.r),
            child:
            Scaffold(
              appBar: AppBar(
                title: Text(
                  "Bookmarks",
                  style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
              ),
              body: ListView.builder(
                itemCount: bookmarks.length,
                itemBuilder: (context, index) {
                  final article = bookmarks[index];
              
                  return 
                  NewsTile(news: article);
                },
              ),
            ),
          );
        }

        // Fallback for other states
        return Center(child: Text("No bookmarks yet",style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold),));
      },
    );
  }
}
