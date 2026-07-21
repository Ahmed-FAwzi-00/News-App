import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/feature/auth/model/news_model.dart';
import 'package:news_app/feature/presentation/cubit/bookmark_cubit/bookmark_cubit.dart';
import 'package:news_app/feature/presentation/cubit/bookmark_cubit/bookmark_state.dart';

class ArticleDetailsView extends StatelessWidget {
const ArticleDetailsView({
    super.key,
    required this.article,
  });

  final ArticlesModel? article;
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// Header Image
          Stack(
            children: [
              Image.network(
                article?.urlToImage ?? '',
                width: double.infinity,
                height: 320.h,
                fit: BoxFit.cover,
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 30.h,
                  decoration:  BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30.r),
                    ),
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: REdgeInsets.symmetric(horizontal: 24.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Actions
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon:  Icon(Icons.arrow_back),
                      ),

                       Spacer(),

                      BlocBuilder<BookmarkCubit, BookmarkState>(
                        builder: (context,state) {
                          final cubit = context.read<BookmarkCubit>();
                          return IconButton(
                             onPressed: (){
                               cubit.toggleBookmark(article!);
                             },
                            icon: Icon(
                             cubit.bookmarks.contains(article!)
                                      ? Icons.bookmark_outlined
                                      : Icons.bookmark_add_outlined,
                          ),
                           );
                        }
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.share_outlined),
                      ),
                    ],
                  ),

                   SizedBox(height: 12.h),

                  /// Title
                  Text(
                    article?.title ?? '',
                    style:  TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                   SizedBox(height: 20.h),

                  /// Author
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18.r,
                        backgroundImage:
                            NetworkImage(article?.urlToImage ?? ''),
                      ),

                       SizedBox(width: 10.h),

                      Text(
                        article?.author ?? '',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                       Text(" • "),

                      Text(article?.publishedAt ?? ''),
                    ],
                  ),

                   SizedBox(height: 25.h),

                  /// Description
                  Text(
                    article?.description ?? '',
                    style:  TextStyle(
                      fontSize: 18.r,
                      height: 2.h,
                    ),
                  ),

                 SizedBox(height: 20.h),

                  Text(
                    article?.content ?? '',
                    style: TextStyle(
                      fontSize: 18.sp,
                      height: 1.7,
                    ),
                  ),

                 SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}