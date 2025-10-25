import 'dart:math';

import 'package:flutter/material.dart';
import 'package:grouth/crudopration/crudtutorial.dart';

class UpdateScreen extends StatelessWidget {
  
  
  UpdateScreen({super.key,
  required this.namecontroller,
  required this.emailcontroller,
  required this.numbercontroller,
  required this.id,
  
  });
  TextEditingController namecontroller;
  TextEditingController emailcontroller;
  TextEditingController numbercontroller;
  String id;
  

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      showDialog(context: context, builder: (context){
          return Dialog(
            child: Container(
              height: 600,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                children: [
                  SizedBox(height: 180,),
                  Text('Crud Opration',style: TextStyle(fontSize: 30,color: Colors.purpleAccent),),
                  SizedBox(height: 30,),
                  TextFormField(
                    controller: namecontroller,
                    decoration: InputDecoration(
                      hintText: 'name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                    ),
                  ),
                   SizedBox(height: 15,),
                  TextFormField(
                    controller:emailcontroller,
                    decoration: InputDecoration(
                      hintText: 'email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                    ),
                  ),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller:numbercontroller,
                    decoration: InputDecoration(
                      hintText: 'phonenumber',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                    ),
                  ),
                  SizedBox(height: 30,),
                  ElevatedButton(onPressed: (){
                    CrudTutorial().Update(
                      id,
                     namecontroller.text,
                      emailcontroller.text,
                       numbercontroller.text);

                       Navigator.pop(context);
                       namecontroller.clear();
                       emailcontroller.clear();
                       numbercontroller.clear();
                           
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Successful Update'))
                      );
                
                  }, 
                  style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purpleAccent,
                  shape: RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.circular(10))),
                  child: Text('Update',style: TextStyle(fontSize: 
                  20,color: Colors.white,fontWeight: FontWeight.bold
                  ),)),
                ],
                          ),
              ),
            ), 
          );
      });
    },
     icon:Icon(Icons.edit));
  }
}