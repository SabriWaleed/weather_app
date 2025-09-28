import 'package:dio/dio.dart';
import 'package:weather/models/weather_model.dart';

class WeatherService {
  Dio dio;
  String baseUrl = "http://api.weatherapi.com/v1";
  String apiKey = "e6d7b584236d4ef898d152810241809";
  WeatherService(this.dio);

  Future<WeatherModel> getNews({required String city}) async {
    try {
      Response response =
          await dio.get('$baseUrl/forecast.json?key=$apiKey&days=1&q=$city');
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMassage = e.response?.data['error']['message'] ??
          'oops there was an error, try later';
      throw Exception(errorMassage);
    } catch (e) {
      // log(e.toString()); //علشان انا كا مطور افهم الاكسبشن ده
      throw Exception('oops there was an error, try later');
    }
  }
}
