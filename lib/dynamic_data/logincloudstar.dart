import 'package:flutter/material.dart';
import 'package:grouth/dynamic_data/crudpop.dart';
import 'package:grouth/dynamic_data/dynamic.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login_auth extends StatefulWidget {
  const Login_auth({super.key});

  @override
  State<Login_auth> createState() => _Login_authState();
}

class _Login_authState extends State<Login_auth> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  final GlobalKey<FormState> FormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(13.0),
          child: Form(
            key: FormKey,
            child: Column(
              children: [
                const SizedBox(height: 70),
                const Text(
                  'Login page',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.purpleAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: namecontroller,
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Please fill your name' : null,
                  decoration: InputDecoration(
                    hintText: 'Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: emailcontroller,
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Please fill your email' : null,
                  decoration: InputDecoration(
                    hintText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (FormKey.currentState!.validate()) {
                      await Crudpop().Login_auth(
                        namecontroller.text,
                        emailcontroller.text,
                      );

                      // ✅ Save user email locally
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setString('email', emailcontroller.text);

                      // ✅ Navigate to Dynamic Page
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const Dynamic()),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          backgroundColor: Colors.green,
                          content: Text('Login successfully ✅'),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          backgroundColor: Colors.red,
                          content: Text('Please fill all fields 👎'),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: const Size(350, 50),
                    backgroundColor: Colors.purpleAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
