import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:grouth/crudopration/crudtutorial.dart';
import 'package:grouth/dynamic_data/crudpop.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Dynamic extends StatefulWidget {
  const Dynamic({super.key});

  @override
  State<Dynamic> createState() => _DynamicState();
}

class _DynamicState extends State<Dynamic> {
  String? userEmail;

  @override
  void initState() {
    super.initState();
    loadUserEmail();
  }

  Future<void> loadUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userEmail = prefs.getString('email');
    });
  }

  @override
  Widget build(BuildContext context) {
    if (userEmail == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile Data"),
        backgroundColor: Colors.purpleAccent,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: Crudpop().Dynamic(),
        builder: (context, snapshots) {
          if (snapshots.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.purpleAccent),
            );
          }

          if (!snapshots.hasData || snapshots.data!.docs.isEmpty) {
            return const Center(child: Text("No data found 📭"));
          }

          // ✅ Filter only logged-in user's data
          final userDocs = snapshots.data!.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return data['email'] == userEmail;
          }).toList();

          if (userDocs.isEmpty) {
            return const Center(child: Text("No record for this user"));
          }

          return ListView.builder(
  itemCount: userDocs.length,
  itemBuilder: (context, index) {
    var map = userDocs[index].data() as Map<String, dynamic>;
    String name = map["name"] ?? "No Name";

    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: ListTile(
        leading: const Icon(Icons.person, color: Colors.purpleAccent),
        title: Text(
          'hello 👋 $name', // Only display name
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  },
);

        },
      ),
    );
  }
}
