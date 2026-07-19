import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/helper/my_navigator.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/utils/app_colors.dart';

import 'package:news_app/feature/presentation/view/google_map_view.dart';

class LetStartView extends StatelessWidget {
  const LetStartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xff2249D4), Color(0xffE9EEFA)],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(AppImages.flag),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: 430.w,
              height: 420.h,
              padding: EdgeInsets.symmetric(vertical: 42.r, horizontal: 25.r),

              decoration: BoxDecoration(
                color: Color(0xffFFFFFF),
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
              ),
              child: Column(
                children: [
                  Text(
                    "Get The Latest News\n And Updates",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 23.h),
                  Text(
                    "From Politics to Entertainment:\n Your One-Stop Source for Comprehensive Coverage of the Latest News and Developments Across the Glob will be right on your hand.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 25.h),
                  InkWell(
                    onTap: () => goTo(context, page: GoogleMapView(), state: NavigatorStatee.pushReplace),
                    child: Container(
                      height: 56.h,
                      width: 140.w,

                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: REdgeInsets.all(16.r),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Explore",
                              style: TextStyle(color: AppColors.white),
                            ),
                            SizedBox(width: 20.w),
                            Icon(Icons.arrow_right_alt, color: AppColors.white),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
