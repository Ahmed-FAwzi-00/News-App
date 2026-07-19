import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/helper/my_navigator.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/core/widget/custom_svg.dart';
import 'package:news_app/feature/auth/model/news_model.dart';
import 'package:news_app/feature/presentation/cubit/get_highight_cubit/get_hiLi_cubit.dart';
import 'package:news_app/feature/presentation/cubit/get_highight_cubit/get_hiLi_state.dart';
import 'package:news_app/feature/presentation/view/artical_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.username});
  final String username;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetHighLCubit()..fetch(),
      child: Scaffold(
       
        appBar: AppBar(
          toolbarHeight: 100.r,
          automaticallyImplyLeading: false,
          title: HomeHeader(userName: username),
        ),
        body: BlocBuilder<GetHighLCubit, GetHighLState>(
          builder: (context, state) {
            if (state is GetHighLLoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is GetHighLErrorState) {
              return Text(
                state.error,
                style: TextStyle(color: AppColors.error),
              );
            } else if (state is GetHighLSuccessState) {
              if (state.artical.isEmpty) {
                return Center(
                  child: Column(
                    children: [
                      SizedBox(height: 143.h),
                      Text(
                        'There are no tasks yet,',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w300,
                          color: AppColors.lightBlack,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 76.h),
                      SizedBox(
                        height: 206.h,
                        width: double.infinity,
                        child: CustomSvg(path: AppSVG.logo),
                      ),
                    ],
                  ),
                );
              } else if (state.artical.isNotEmpty) {
                return RefreshIndicator(
                  onRefresh: () async {
                    await GetHighLCubit.get(context).fetch();
                  },
                  child: ListView(
                    physics: AlwaysScrollableScrollPhysics(),
                    padding: REdgeInsets.all(20.r),
                    children: [
                      FeaturedCard(article: state.artical.first),

                      SizedBox(height: 20.h),
                      Text(
                        'Most Popular',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20.h),

                      SizedBox(
                        height: 280,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.artical.length,
                          separatorBuilder: (_, __) => SizedBox(width: 16.w),
                          itemBuilder: (context, index) {
                            return PopularCard(article: state.artical[index]);
                          },
                        ),
                      ),
                    ],
                  ),
                );
              }
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  final String userName;
  const HomeHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEE d MMM, yyyy').format(DateTime.now());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning,",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            SizedBox(height: 4.h),
            Text(
              userName,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 6.h),

            Text(
              today,
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Row(
          children: [
            Icon(Icons.wb_sunny, color: Colors.orange, size: 30.sp),
            SizedBox(width: 8.w),
            Text(
              "Sunny 32°C",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    );
  }
}

class PopularCard extends StatelessWidget {
  final ArticlesModel article;
  final VoidCallback? onTap;

  const PopularCard({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => goTo(
        context,
        page: ArticleDetailsView(article: article),
        state: NavigatorStatee.push,
      ),

      child: SizedBox(
        width: 180.w,
        child: Container(
          color: Color.fromARGB(252, 245, 243, 243),
          padding: REdgeInsets.all(12.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.network(
                  article.urlToImage ?? '',
                  height: 180,
                  width: 180.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10.sp),
              Text(
                article.title ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
              ),
              SizedBox(height: 6.h),
              Text(
                article.content ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey, fontSize: 10.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeaturedCard extends StatelessWidget {
  final ArticlesModel? article;

  const FeaturedCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => goTo(
        context,
        page: ArticleDetailsView(article: article),
        state: NavigatorStatee.push,
      ),
      child: SizedBox(
        height: 300.h,
        width: double.infinity,
        child: Stack(
          children: [
            /// Image
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.network(
                article?.urlToImage ?? '',
                height: 250.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            /// Black Gradient
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: .8),
                    ],
                  ),
                ),
              ),
            ),

            /// Text
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      article?.title ?? '',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    article?.author ?? '',
                    style: TextStyle(color: Colors.white, fontSize: 18.sp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
