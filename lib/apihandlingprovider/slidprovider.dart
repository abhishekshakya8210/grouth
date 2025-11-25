import 'package:flutter/widgets.dart';

class Slidprovider with ChangeNotifier{
  double index = 0.1;
  void setvalue(value){
    index = value;
    notifyListeners();
  }
}