import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

class Modeprovider with ChangeNotifier{
  List abhishek = [];

  
     

  Future<void> fetchingdata() async {
    var response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/albums'));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      
        abhishek = data; 
        notifyListeners();
    
    } else {
      print("Failed to load data: ${response.statusCode}");
    }
  }

  }

  
