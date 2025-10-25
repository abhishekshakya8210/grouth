import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

class Simpleprovider with ChangeNotifier{
  List<dynamic> abhishek = [];
Future<void> abhishekapi()async{
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
  var data = jsonDecode(response.body);
  if(response.statusCode==200){
    
      abhishek = data;
      notifyListeners();
  }
}
}