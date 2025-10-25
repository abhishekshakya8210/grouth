import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  void SignUp(String email , String password)async{
    try{
        await _auth.createUserWithEmailAndPassword(
          email: email,
           password: password
           );

           ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('LOGIN athantication susseccful'))
           );
    }
     on FirebaseAuthException    catch(e){
      print('authantication error');
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Center(child: Form(
          key: _formkey,
          child: Column(
            children: [
              SizedBox(height: 180,),
              Text('Crud Opration',style: TextStyle(fontSize: 30,color: Colors.purpleAccent),),
              SizedBox(height: 30,),
              TextFormField(
                controller: emailcontroller,
                validator: (value) {
                  if(value==null ||value.isEmpty){
                    return 'enter you email';
                  }
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(
                  hintText: 'email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ),
              ),
               SizedBox(height: 15,),
              TextFormField(
                controller: passwordcontroller,
                validator: (value) {
                  if(value==null ||value.isEmpty){
                    return 'enter you password';
                  }
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(
                  hintText: 'password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ),
              ),
              SizedBox(height: 30,),
              ElevatedButton(onPressed: (){
                if(_formkey.currentState!.validate()){
                  print('validate successful');
                  SignUp(emailcontroller.text, passwordcontroller.text);
                }

              }, 
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50),backgroundColor: Colors.purpleAccent,
              shape: RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.circular(10))),
              child: Text('SignUp',style: TextStyle(fontSize: 
              20,color: Colors.white,fontWeight: FontWeight.bold
              ),)),
            ],
          ),
        ),),
      )
    );
  }
}