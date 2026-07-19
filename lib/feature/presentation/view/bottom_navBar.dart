import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/presentation/cubit/navBar_cubit/navBar_cubit.dart';
import 'package:news_app/feature/presentation/view/bookmark_view.dart';
import 'package:news_app/feature/presentation/view/explor_view.dart';
import 'package:news_app/feature/presentation/view/home_view.dart';
import 'package:news_app/feature/presentation/view/weather_view.dart';

class MainView extends StatelessWidget {
  const MainView({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavigationCubit(),
      child: BlocBuilder<NavigationCubit, int>(
        builder: (context, index) {
          final pages = [
            HomeView(username: username),
             ExploreView(),
             BookmarkView(),
            WeatherView(username: username),
          ];

          return Scaffold(
            body: IndexedStack(index: index, children: pages),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: index,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.grey,
              onTap: (newIndex) {
                context.read<NavigationCubit>().changeIndex(newIndex);
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.public_outlined),
                  activeIcon: Icon(Icons.public),
                  label: "Explore",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.bookmark_border),
                  activeIcon: Icon(Icons.bookmark),
                  label: "Bookmark",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.cloud_outlined),
                  activeIcon: Icon(Icons.cloud),
                  label: "Weather",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
