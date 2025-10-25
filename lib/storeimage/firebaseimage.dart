import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageWithFirebase extends StatefulWidget {
  const ImageWithFirebase({super.key});

  @override
  State<ImageWithFirebase> createState() => _ImageWithFirebaseState();
}

class _ImageWithFirebaseState extends State<ImageWithFirebase> {
  File? _image;
  final picker = ImagePicker();
  Future getImageGallery()async{
    final PickedFile = await picker.pickImage(source: ImageSource.gallery,imageQuality: 80);
   if(PickedFile!=null){
    setState(() {
      _image = File(PickedFile.path);
    });
    print('object');
   }else{
    print('no image pic');
   }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                getImageGallery();
              },
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Center(
                  child:_image!=null?Image.file(_image!.absolute) :Icon(
                    Icons.image,
                    size: 100,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Add your upload logic here
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'Upload Image',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
