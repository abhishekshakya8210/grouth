import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

class Newmodeprovide with ChangeNotifier{
   List abhishek = [];
  Future<void> fetchapi()async{
   var responce = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos'));
   if(responce.statusCode==200){
    var data = jsonDecode(responce.body);
    
      abhishek = data;
  notifyListeners();
   }
  }

}