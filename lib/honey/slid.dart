import 'package:flutter/material.dart';
import 'package:grouth/apihandlingprovider/slidprovider.dart';
import 'package:provider/provider.dart';

class Slid extends StatefulWidget {
  const Slid({super.key});

  @override
  State<Slid> createState() => _SlidState();
}

class _SlidState extends State<Slid> {
  
  @override
  Widget build(BuildContext context) {
  var slidprovider  = Provider.of<Slidprovider>(context);
    return Scaffold(
      body: Center(child: Column(children: [
        SizedBox(height: 40,),
         Slider(
          min: 0,
          max: 1,
          value: slidprovider.index, onChanged: ( value){
        slidprovider.setvalue(value);
        
      
         }),
         Row(
            children: [
              Expanded(
                child: Container(
                height: 500,
                  color: Colors.pink.withOpacity(slidprovider.index),
                ),
              ),
               Expanded(
                child: Container(
                height: 500,
                  color: Colors.green.withOpacity(slidprovider.index),
                ),
              ),
            ],
          )
          


             ],),)
    );
  }
}