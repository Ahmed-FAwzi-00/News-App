import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/utils/app_colors.dart';
import 'package:news_app/feature/auth/model/news_model.dart';
import 'package:news_app/feature/presentation/cubit/get_weather_cubit/get_weather_cubit.dart';
import 'package:news_app/feature/presentation/cubit/get_weather_cubit/get_weather_state.dart';
import 'package:news_app/feature/presentation/view/home_view.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key, required this.username});
  final String username;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit()..fetch(),
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 100.r,
          automaticallyImplyLeading: false,
          title: HomeHeader(userName: username),
        ),
        body: BlocBuilder<GetWeatherCubit, GetWeatherState>(
          builder: (context, state) {
            if (state is GetLoadingWeatherState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is GetErrorWeatherState) {
              return Text(
                state.error,
                style: TextStyle(color: AppColors.error),
              );
            } else if (state is GetSuccessWeatherState) {
              WeatherResponse? weather = state.weather;
              int time = weather.sys?.sunrise ?? 0;
              DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
                time * 1000,
              );
              String format = DateFormat('h:mm a').format(dateTime);
              int tempInCelsius = (weather.main?.temp ?? 0).toInt() - 273;
              int feelsLikeInCelsius =
                  (weather.main?.feelsLike ?? 0).toInt() - 273;
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${weather.name ?? "Zagazi"} - ${weather.sys?.country}",
                                style: TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "$tempInCelsius°C",
                                style: TextStyle(
                                  fontSize: 70,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Icon(Icons.wb_sunny, size: 90, color: Colors.amber),
                        ],
                      ),

                      SizedBox(height: 10),

                      Text(
                        "${weather.weather?[0].main} - ${weather.weather?[0].description}",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      Text(
                        "Feels like $feelsLikeInCelsius°C",
                        style: TextStyle(color: Colors.grey),
                      ),

                      SizedBox(height: 40),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          WeatherInfo(
                            icon: Icons.thermostat,
                            value: "${weather.main?.temp}°",
                            title: "Fahrenheit",
                          ),
                          WeatherInfo(
                            icon: Icons.air,
                            value: "${(weather.main?.pressure ?? 0)} atm",
                            title: "Pressure",
                          ),
                        ],
                      ),

                      SizedBox(height: 35),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          WeatherInfo(
                            icon: Icons.wb_sunny_outlined,
                            value: "${format}",
                            title: "Sun Rise",
                          ),
                          WeatherInfo(
                            icon: Icons.water_drop_outlined,
                            value: "${weather.main?.humidity ?? 0}%",
                            title: "Humidity",
                          ),
                        ],
                      ),

                      SizedBox(height: 55),

                      Center(
                        child: SizedBox(
                          width: 220,
                          height: 50,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff4169E1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {},
                            icon: Icon(Icons.location_on, color: Colors.white),
                            label: Text(
                              "Change Location",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String value;
  final String title;

  WeatherInfo({
    super.key,
    required this.icon,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 32),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}
