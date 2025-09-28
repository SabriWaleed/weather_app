import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cupets/get_weather_cupets/get_weather_cupet.dart';
import 'package:weather/cupets/get_weather_cupets/get_weather_states.dart';
import 'package:weather/screens/home_info_page.dart';
import 'package:weather/screens/search_page.dart';
import 'package:weather/screens/weather_info_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text(
          "Weather App",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: Colors.white,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return const SearchPage();
              }));
            },
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCupet, WeatherState>(
        builder: (context, state) {
          if (state is NoWeatherState) {
            return const HomeInfoPage();
          } else if (state is GetWeatherState) {
            return WeatherInfoPage(
              weatherModel: state.weatherModel,
            );
          } else {
            return const Text('oops try later');
          }
        },
      ),
    );
  }
}
