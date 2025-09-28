import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cupets/get_weather_cupets/get_weather_cupet.dart';
import 'package:weather/cupets/get_weather_cupets/get_weather_states.dart';
import 'package:weather/screens/home_page.dart';


void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCupet(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCupet, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                  primaryColor: getThemeColor(
                      BlocProvider.of<GetWeatherCupet>(context)
                          .weatherModel
                          ?.weatherCondition)),
              debugShowCheckedModeBanner: false,
              home: const HomePage(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) return Colors.blue;
  if (condition == "Sunny") {
    return Colors.orange;
  } else if (condition == "Partly cloudy") {
    return Colors.blueGrey;
  } else if (condition == "Cloudy") {
    return Colors.grey;
  } else if (condition == "Overcast") {
    return Colors.blueGrey;
  } else if (condition == "Mist") {
    return Colors.lightBlue;
  } else if (condition == "Patchy rain possible") {
    return Colors.blue;
  } else if (condition == "Patchy snow possible") {
    return Colors.cyan;
  } else if (condition == "Patchy sleet possible") {
    return Colors.teal;
  } else if (condition == "Patchy freezing drizzle possible") {
    return Colors.cyan;
  } else if (condition == "Thundery outbreaks possible") {
    return Colors.purple;
  } else if (condition == "Blowing snow") {
    return Colors.lightBlue;
  } else if (condition == "Blizzard") {
    return Colors.lightBlue;
  } else if (condition == "Fog") {
    return Colors.grey;
  } else if (condition == "Freezing fog") {
    return Colors.blueGrey;
  } else if (condition == "Patchy light drizzle") {
    return Colors.blue;
  } else if (condition == "Light drizzle") {
    return Colors.blue;
  } else if (condition == "Freezing drizzle") {
    return Colors.cyan;
  } else if (condition == "Heavy freezing drizzle") {
    return Colors.cyan;
  } else if (condition == "Patchy light rain") {
    return Colors.blue;
  } else if (condition == "Light rain") {
    return Colors.blue;
  } else if (condition == "Moderate rain at times") {
    return Colors.blue;
  } else if (condition == "Moderate rain") {
    return Colors.blue;
  } else if (condition == "Heavy rain at times") {
    return Colors.blue;
  } else if (condition == "Heavy rain") {
    return Colors.blue;
  } else if (condition == "Light freezing rain") {
    return Colors.cyan;
  } else if (condition == "Moderate or heavy freezing rain") {
    return Colors.cyan;
  } else if (condition == "Light sleet") {
    return Colors.teal;
  } else if (condition == "Moderate or heavy sleet") {
    return Colors.teal;
  } else if (condition == "Patchy light snow") {
    return Colors.cyan;
  } else if (condition == "Light snow") {
    return Colors.lightBlue;
  } else if (condition == "Patchy moderate snow") {
    return Colors.lightBlue;
  } else if (condition == "Moderate snow") {
    return Colors.lightBlue;
  } else if (condition == "Patchy heavy snow") {
    return Colors.lightBlue;
  } else if (condition == "Heavy snow") {
    return Colors.lightBlue;
  } else if (condition == "Ice pellets") {
    return Colors.lightBlue;
  } else if (condition == "Light rain shower") {
    return Colors.blue;
  } else if (condition == "Moderate or heavy rain shower") {
    return Colors.blue;
  } else if (condition == "Torrential rain shower") {
    return Colors.blue;
  } else if (condition == "Light sleet showers") {
    return Colors.teal;
  } else if (condition == "Moderate or heavy sleet showers") {
    return Colors.teal;
  } else if (condition == "Light snow showers") {
    return Colors.lightBlue;
  } else if (condition == "Moderate or heavy snow showers") {
    return Colors.lightBlue;
  } else if (condition == "Light showers of ice pellets") {
    return Colors.lightBlue;
  } else if (condition == "Moderate or heavy showers of ice pellets") {
    return Colors.lightBlue;
  } else if (condition == "Patchy light rain with thunder") {
    return Colors.blueGrey;
  } else if (condition == "Moderate or heavy rain with thunder") {
    return Colors.purple;
  } else if (condition == "Patchy light snow with thunder") {
    return Colors.purple;
  } else if (condition == "Moderate or heavy snow with thunder") {
    return Colors.purple;
  } else {
    return Colors.blueGrey;
  }
}
