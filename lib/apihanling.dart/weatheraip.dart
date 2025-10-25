import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:grouth/apihandlingprovider/weatherprovider.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class WeatherApi extends StatefulWidget {
  const WeatherApi({super.key});

  @override
  State<WeatherApi> createState() => _WeatherApiState();
}

class _WeatherApiState extends State<WeatherApi> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<Weatherprovider>(context,listen: false).fatchingdata();
  }

  
  @override
  Widget build(BuildContext context) {
    final weatherprovider = Provider.of<Weatherprovider>(context);
    
    return Scaffold(
      body: weatherprovider.abhishek==null?Center(child: CircularProgressIndicator(),):
     Card(
  child: Column(
    children: [
      Text("Weather: ${weatherprovider.abhishek!['weather'][0]['main']}"),
      Text("Temperature: ${weatherprovider.abhishek!['main']['temp'].toString()}"),
      Text("Feels Like: ${weatherprovider.abhishek!['main']['feels_like'].toString()}"),
    ],
  ),
)

    );
  }
}