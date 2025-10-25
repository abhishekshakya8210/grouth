
import 'package:flutter/material.dart';
import 'package:grouth/crudopration/crudtutorial.dart';
import 'package:grouth/crudopration/readscreen.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController numbercontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.purpleAccent,
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ReadScreen(
            namecontroller: namecontroller, 
          emailcontroller: emailcontroller,
           numbercontroller: numbercontroller
           )
          ));
        },child: Icon(Icons.add,color: Colors.white,),),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Center(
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
                CrudTutorial().CreateScreen(
                  namecontroller.text,
                 emailcontroller.text,
                  numbercontroller.text
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('your data uploaded'))
                  );

              }, 
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purpleAccent,
              shape: RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.circular(10))),
              child: Text('Submit',style: TextStyle(fontSize: 
              20,color: Colors.white,fontWeight: FontWeight.bold
              ),)),
            ],
          ),
        ),),
      );
    
  }
}