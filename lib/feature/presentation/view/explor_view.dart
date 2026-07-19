import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/helper/my_navigator.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/feature/auth/model/news_model.dart';
import 'package:news_app/feature/presentation/cubit/get_articals_cubit/get_art_cubit.dart';
import 'package:news_app/feature/presentation/cubit/get_articals_cubit/get_art_state.dart';
import 'package:news_app/feature/presentation/view/artical_view.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      "Travel",
      "Technology",
      "Business",
      "Science",
    ];

    return BlocProvider(
      create: (context) => GetNewsCubit()..fetch(),
      child: Scaffold(
        body: BlocBuilder<GetNewsCubit, GetNewsState>(
          builder: (context, state) {
            if (state is GetLoadingNewsState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is GetErrorNewsState) {
              return Text(
                state.error,
                style: TextStyle(color: AppColors.error),
              );
            } else if (state is GetSuccessNewsState) {
              return RefreshIndicator(
                onRefresh: () async {
                  await GetNewsCubit.get(context).fetch();
                },
                child: SafeArea(
                  child: Padding(
                    padding: REdgeInsets.symmetric(horizontal: 18.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10.h),

                        /// Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Explore",
                              style: TextStyle(
                                fontSize: 30.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.search),
                            ),
                          ],
                        ),

                        SizedBox(height: 15),

                        /// Categories
                        SizedBox(
                          height: 38,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: categories.length,
                            // ignore: unnecessary_underscores
                            separatorBuilder: (_, __) => SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              return Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    166,
                                    166,
                                    166,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    categories[index],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        SizedBox(height: 20.h),

                        Expanded(
                          child: ListView(
                            physics: AlwaysScrollableScrollPhysics(),
                            children: [
                              // FeaturedArticle(news: state.artical.first),
                              SizedBox(height: 20.h),
                              SizedBox(
                                height: 400,
                                child: ListView.separated(
                                  itemCount: state.artical.length,
                                  // ignore: unnecessary_underscores
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 16.w),
                                  itemBuilder: (context, index) {
                                    return NewsTile(news: state.artical[index]);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}

class FeaturedArticle extends StatelessWidget {
  const FeaturedArticle({super.key, required this.news});
  final ArticlesModel news;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(
            news.urlToImage ?? '',
            height: 190.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          news.title ?? '',
          style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            CircleAvatar(
              radius: 12.r,
              child: Icon(Icons.person, size: 15.r),
            ),
            SizedBox(width: 8.w),
            Text(
              "${news.author ?? 'Unknown Author'} ",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}

class NewsTile extends StatelessWidget {
  final ArticlesModel news;

  const NewsTile({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => goTo(
        context,
        page: ArticleDetailsView(article: news),
        state: NavigatorStatee.push,
      ),

      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 90,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      news.title ?? "",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17.sp,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 10.r,
                        child: Icon(Icons.person, size: 13.r),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        news.author ?? '',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 15.w),
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.network(
              news.urlToImage ?? '',
              width: 95.w,
              height: 85.h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
