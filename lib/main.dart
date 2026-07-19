import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/feature/presentation/cubit/bookmark_cubit/bookmark_cubit.dart';
import 'package:news_app/feature/presentation/view/splach_view.dart';

void main() async {
 
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookmarkCubit(),
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              scaffoldBackgroundColor: Color(0xffF3F5F4),
      
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
            ),
            home: SplashView(),
      
          );
        },
      ),
    );
  }
}
