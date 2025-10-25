import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:grouth/apihandlingprovider/simpleprovider.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class SimpleScreenApi extends StatefulWidget {
  const SimpleScreenApi({super.key});

  @override
  State<SimpleScreenApi> createState() => _SimpleScreenApiState();
}

class _SimpleScreenApiState extends State<SimpleScreenApi> {

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<Simpleprovider>(context,listen: false).abhishekapi();
  }
  @override
  Widget build(BuildContext context) {
    final simpleprovider = Provider.of<Simpleprovider>(context,);
    return Scaffold(
      body: simpleprovider.abhishek.isEmpty?Center(child: CircularProgressIndicator(),):
      ListView.builder(
        itemCount: simpleprovider.abhishek.length,
        itemBuilder: (context,index){
        return Card(
        child: Column(
          children: [
            Text(simpleprovider.abhishek[index]['id'].toString()),
             Text(simpleprovider.abhishek[index]['title']),
              Text(simpleprovider.abhishek[index]['body']),
          ],
        ),
      );
      })
    );
  }
}