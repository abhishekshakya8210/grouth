import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Crudpop {
  final CollectionReference obj =
      FirebaseFirestore.instance.collection('shivani');

  Future<DocumentReference<Object?>> Login_auth(
      String name, String email) async {
    return obj.add({
      'name': name,
      'email': email,
    });
  }

  Stream<QuerySnapshot> Dynamic() {
    return obj.snapshots();
  }
}
