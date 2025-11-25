import 'package:flutter/foundation.dart';

class Provider2 with ChangeNotifier{
  int index = 0;
  void setvalue(){
    index++;
    notifyListeners();
  }

}