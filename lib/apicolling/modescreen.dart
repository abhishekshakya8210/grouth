import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:grouth/apihandlingprovider/modeprovider.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class ModeScreen extends StatefulWidget {
  const ModeScreen({super.key});

  @override
  State<ModeScreen> createState() => _ModeScreenState();
}

class _ModeScreenState extends State<ModeScreen> {
 
  @override
  void initState() {
    super.initState();
     Provider.of<Modeprovider>(context,listen: false).fetchingdata();
  }

  @override
  Widget build(BuildContext context) {
    var modeprovider = Provider.of<Modeprovider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Users List")),
      body: modeprovider.abhishek.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: modeprovider.abhishek.length,
              itemBuilder: (context, index) {
                return Card(
                  child: Column(
                    children: [
                      Text(modeprovider.abhishek[index]['id'].toString()),
                      Text(modeprovider.abhishek[index]['userId'].toString()),
                      Text(modeprovider.abhishek[index]['title']),
                      
                    ],
                  )
                );
              },
            ),
    );
  }
}
