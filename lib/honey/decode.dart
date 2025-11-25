import 'package:flutter/material.dart';
import 'package:grouth/honey/provider.dart';
import 'package:provider/provider.dart';

class Decode extends StatelessWidget {
  const Decode({super.key});

  @override
  Widget build(BuildContext context) {
    var provider2 = Provider.of<Provider2>(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          provider2.setvalue();
        },
      child:Icon(Icons.add),),
      body: Center(child: Text('hello abhishek ${provider2.index.toString()}'
      ,style: TextStyle(fontSize: 30,color: Colors.amber),),),
    );
  }
}