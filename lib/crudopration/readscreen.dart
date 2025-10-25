import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:grouth/crudopration/crudtutorial.dart';
import 'package:grouth/crudopration/delete.dart';
import 'package:grouth/crudopration/updateScreen.dart';

class ReadScreen extends StatefulWidget {
  
  
   ReadScreen({super.key,
    required this.namecontroller,
  required this.emailcontroller,
  required this.numbercontroller,});
  TextEditingController namecontroller;
  TextEditingController emailcontroller;
  TextEditingController numbercontroller;

  @override
  State<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends State<ReadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(stream: CrudTutorial().ReadScreen(), 
      builder:(context ,snapshots){
        if(snapshots.hasData){
          List Data = snapshots.data!.docs;
          return ListView.builder(
            itemCount: Data.length,
            itemBuilder: (context ,index){
              DocumentSnapshot eachDoc = Data[index];
              String id = eachDoc.id;
              Map<String,dynamic> map = eachDoc.data() as Map<String,dynamic>;
              String name = map["Name"];
              String email = map["Email"];
              String number = map["Number"];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name,style: TextStyle(fontSize: 20,),),
                          Text(email,style: TextStyle(fontSize: 18,color: Colors.blueGrey),),
                          Text(number.toString(),style: TextStyle(fontSize: 16,color: Colors.grey),),
                        ],
                      ),
                      UpdateScreen(
                        namecontroller:widget.namecontroller,
                        emailcontroller: widget.emailcontroller,
                         numbercontroller: widget.numbercontroller,
                          id: id),

                         DeleteScreen(id: id)
                    ],

                  ),
                ),
              );

          });
        }else{
          return Center( child: CircularProgressIndicator(),);
        }
      }
        
      
      )
    );
  }
}