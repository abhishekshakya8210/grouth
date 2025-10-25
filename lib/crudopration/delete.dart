import 'package:flutter/material.dart';
import 'package:grouth/crudopration/crudtutorial.dart';

class DeleteScreen extends StatelessWidget {
  String id;
   DeleteScreen({super.key,
  required this.id});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      CrudTutorial().DeleteScreen(id);
    },
     icon: Icon(Icons.delete,color: Colors.red,));
  }
}