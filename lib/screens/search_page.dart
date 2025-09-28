import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cupets/get_weather_cupets/get_weather_cupet.dart';


class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), //change Back icon color
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text(
          "Search A City",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
        child: TextField(
          onSubmitted: (value) async {
            var getweathercubit = BlocProvider.of<GetWeatherCupet>(context);
            getweathercubit.getWeather(cityName: value);
            Navigator.pop(context);
          },
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 23, horizontal: 16),
            hintText: "Search A Ciy",
            hintStyle: const TextStyle(color: Colors.grey),
            labelText: "Search",
            labelStyle: const TextStyle(color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: Theme.of(context).primaryColor,
              ),
            ),
            suffixIcon: const Icon(Icons.search),
            suffixIconColor: Theme.of(context).primaryColor,
          ),
        ),
      ),
    );
  }
}
