import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:grouth/apihandlingprovider/newmodeprovide.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class Newmodescreen extends StatefulWidget {
  const Newmodescreen({super.key});

  @override
  State<Newmodescreen> createState() => _NewmodescreenState();
}

class _NewmodescreenState extends State<Newmodescreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<Newmodeprovide>(context,listen: false).fetchapi();
  }
  @override
  Widget build(BuildContext context) {
  var  newmodeprovide = Provider.of<Newmodeprovide>(context);
    return Scaffold(
      body: newmodeprovide.abhishek.isEmpty
      ?Center(child: CircularProgressIndicator(),)
      :ListView.builder(itemBuilder: (context,index){
       return Card(
        child: Column(
          children: [
              Text(newmodeprovide.abhishek[index]['id'].toString()),
              Text(newmodeprovide.abhishek[index]['title']),
              Text(newmodeprovide.abhishek[index]['userId'].toString()),
              Text(newmodeprovide.abhishek[index]['completed'].toString()),
                        ],
        ),
       );
      })
    );
  }
}