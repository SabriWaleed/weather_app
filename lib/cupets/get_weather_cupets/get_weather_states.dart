import 'package:weather/models/weather_model.dart';

class WeatherState {}

class NoWeatherState extends WeatherState {}

class GetWeatherState extends WeatherState {
  final WeatherModel weatherModel;

  GetWeatherState({required this.weatherModel});
}

class FailureWeatherState extends WeatherState {}
