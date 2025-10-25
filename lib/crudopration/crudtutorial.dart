
import 'package:cloud_firestore/cloud_firestore.dart';

class CrudTutorial {
  final CollectionReference obj  = 
  FirebaseFirestore.instance.collection('grouth');
  Future<Future<DocumentReference<Object?>>>CreateScreen(
    String name,
    String email,
    String number,
  )async{
    return obj.add({
      "Name": name,
      "Email": email,
      "Number": number
    });
    
  }
  Stream<QuerySnapshot>ReadScreen(){
    return obj.snapshots();
  }


  //

  Future<void>Update(
    String id,
    String name,
    String email,
    String number,
  ){
    return obj.doc(id).update({
        "Name": name,
      "Email": email,
      "Number": number
    });
  }



  //delete opration

  Future<void>DeleteScreen(String id){
    return obj.doc(id).delete();

  }
}
