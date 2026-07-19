import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/helper/my_navigator.dart';
import 'package:news_app/core/utils/app_assets.dart';
import 'package:news_app/core/widget/custom_btn.dart';
import 'package:news_app/core/widget/custom_text_field.dart';
import 'package:news_app/feature/presentation/view/bottom_navBar.dart';

class GoogleMapView extends StatelessWidget {
  const GoogleMapView({super.key});

  @override
  Widget build(BuildContext context) {
    final userName = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: CustomTextField(
          controller: userName,
          prefixIcon: Icon(Icons.person_2_outlined),
          hintText: "User Name",
        ),
      ),
      body: Stack(
        children: [
          Align(
            widthFactor: 50.r,
            alignment: Alignment.topCenter,
            child: Image.asset(AppImages.googleMaps, fit: BoxFit.cover),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 70.h,
              width: 150.w,

              child: Column(
                children: [
                  CustomBtn(
                    onTap: () {
                      goTo(
                        context,
                        page: MainView(username: userName.text),
                        state: NavigatorStatee.pushReplace,
                      );
                    },
                    text: "Next",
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
