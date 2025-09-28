import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cupets/get_weather_cupets/get_weather_states.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';

class GetWeatherCupet extends Cubit<WeatherState> {
  GetWeatherCupet() : super(NoWeatherState());
  WeatherModel? weatherModel;
  void getWeather({required String cityName}) async {
    try {
      weatherModel = await WeatherService(Dio()).getNews(city: cityName);
      emit(GetWeatherState(weatherModel: weatherModel!));
    } catch (e) {
      emit(FailureWeatherState());
    }
  }
}
