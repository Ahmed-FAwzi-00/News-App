import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/core/helper/my_navigator.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/feature/presentation/view/let_start_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
  
}

class _SplashViewState extends State<SplashView> {

   @override
     void initState() {
    Future.delayed(Duration(seconds: 5)).then((v) {
      goTo(context, page: LetStartView(),state: NavigatorStatee.pushReplace);

    });

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(height: 200, width: 300, color: Colors.deepOrange),
          SvgPicture.asset(AppSVG.logo, width: 100, height: 70),
        ],
      ),
    );
  }
}
