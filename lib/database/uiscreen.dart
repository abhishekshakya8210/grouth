import 'package:flutter/material.dart';

class UiScreen extends StatefulWidget {
  const UiScreen({super.key});

  @override
  State<UiScreen> createState() => _UiScreenState();
}

class _UiScreenState extends State<UiScreen> {
  int isselecter = 0;
  @override
  Widget build(BuildContext context) {
    final screenheight = MediaQuery.of(context).size.height;
    final screenwidht  = MediaQuery.of(context).size.width;
    return Scaffold(
       bottomNavigationBar: BottomNavigationBar(
        currentIndex: isselecter,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,

        onTap: (value) {
          setState(() {
            isselecter=value;
          });
          
        },
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: 'home'),
        BottomNavigationBarItem(icon: Icon(Icons.chat),label: 'message'),
        BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'setting'),
        BottomNavigationBarItem(icon: Icon(Icons.person_4),label: 'profile'),
       ]),
      appBar: AppBar(
        title: Icon(Icons.arrow_back_ios,size: 30,color: Colors.green,),
      ),
      body: SingleChildScrollView(
        child: Center(child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text('Explore',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
                  SizedBox(
                    height: screenheight*0.08,
        
                  ),
                  
                ],
              ),
              Container(
                height: 120,
                //color: Colors.pink,
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Expanded(
                    child: Container(
                                  height: 120,
                                  decoration: BoxDecoration(
                                       color: Colors.pink,
                                  ),
                                  child: Center(child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [SizedBox(height: 40,),
                                      Icon(Icons.car_crash,color: Colors.white,),
                                      Text('Motor',style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.white),)
                                    ],
                                  ),),
                                  
                    ),
                  ),
                  Expanded(
                    child: Container(
                                  height: 120,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),),
                                  
                                 // color: Colors.purple,
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 60,
                                         
                                            color: Colors.green,
                                           child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.search,color: Colors.white,),
                                              SizedBox(width: 5,),
                                              Text('classifed',style: TextStyle(color: Colors.white),)
                                            ],
                                           ),),
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Container(
                                          height: 60,
                                         
                                            color: Colors.purple,
                                            child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.edit,color: Colors.white,),
                                              SizedBox(width: 5,),
                                              Text('services',style: TextStyle(color: Colors.white),)
                                            ],
                                           ),),
                                           
                                        ),
                                      )
                                    ],
                                  ),
                                  ),
                  ),/////////////////////////////////////////////////////////////
        
        
                  Expanded(
                    child: Container(
                                  height: 120,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),),
                                  
                                 // color: Colors.purple,
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 60,
                                         
                                            color: Colors.blue,
                                           child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.home_filled,color: Colors.white,),
                                              SizedBox(width: 5,),
                                              Text('properties',style: TextStyle(color: Colors.white),)
                                            ],
                                           ),),
                                        ),
                                      ),
                                      SizedBox(width: 5,),
                                      Expanded(
                                        child: Container(
                                          height: 60,
                                         
                                            color: Colors.orangeAccent,
                                            child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.join_full,color: Colors.white,),
                                              SizedBox(width: 5,),
                                              Text('jobs',style: TextStyle(color: Colors.white),)
                                            ],
                                           ),),
                                           
                                        ),
                                      )
                                    ],
                                  ),
                                  ),
                  ),
                  
               
                ],),
              ),
                          /////////////////////////data part//////////////////////
                          SizedBox(height: screenheight*0.02,),
                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('popular tranding',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
                     Text('View all',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.blue),),
        
                   ],
                 ),
                  SizedBox(height: screenheight*0.02,),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      contain(name: 'Play station'),
                      contain(name: 'Jwalary shop'),
                      contain(name: 'Electronics'),
                      
        
                    ],
                  ),
        
                     SizedBox(height: screenheight*0.02,),
                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('popular tranding',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
                     Text('View all',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.blue),),
        
                   ],
                 ),
                  SizedBox(height: screenheight*0.02,),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      contain(name: 'Play station'),
                      contain(name: 'Jwalary shop'),
                      contain(name: 'Electronics'),
                      
        
                    ],
                  ),
                     SizedBox(height: screenheight*0.02,),
                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('popular tranding',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
                     Text('View all',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.blue),),
        
                   ],
                 ),
                  SizedBox(height: screenheight*0.02,),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      contain(name: 'Play station'),
                      contain(name: 'Jwalary shop'),
                      contain(name: 'Electronics'),
                      
        
                    ],
                  ),
                     SizedBox(height: screenheight*0.02,),
               Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Text('popular tranding',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
                   Text('View all',style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.blue),),

                 ],
               ),
                SizedBox(height: screenheight*0.02,),
                Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    contain(name: 'Play station'),
                    contain(name: 'Jwalary shop'),
                    contain(name: 'Electronics'),
                    

                  ],
                )

        
        
        
            ],
          ),
        )),
      ),
    );
  }
}


class contain extends StatelessWidget {
  String name;
   contain({super.key,
  required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
                      children: [
                        Container(
                          height: 100,
                        width: 105,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQykzoZeCE0p7LeuyHnLYCdPP2jju9d5PaMeA&s'),fit: BoxFit.cover),

                          //color: Colors.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),),
                        Text(name,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.black),)
                      ],
                    );
  }
}