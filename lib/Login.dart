import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:universal_html/html.dart' as html;

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final firestore = FirebaseFirestore.instance;

  final Acontoller = TextEditingController();
  final pcontoller = TextEditingController();

  Future<void> getCredentials() async {
    final snapshot =
        await firestore.collection("Admin").doc("credentials").get();

    final email = snapshot.data()?['email'];
    final pass = snapshot.data()?['password'];

    if (Acontoller.text == email && pcontoller.text == pass) {
      if (kIsWeb) {
        html.window.localStorage['isLoggedIn'] = 'logged';
      } else {
        final storage = FlutterSecureStorage();
        await storage.write(key: 'isLoggedIn', value: 'logged');
      }

      print("🔐 Login successful");

      Acontoller.clear();
      pcontoller.clear();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Search()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wrong Credentials")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 1600,
        height: 1100,
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 223, 246, 255),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 20, color: Colors.black),
                  children: [
                    TextSpan(
                      text: 'C',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: 'SI\n'),
                    TextSpan(
                      text: 'K',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: 'onganthanparai\n'),
                    TextSpan(
                      text: 'N',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: 'orth\n'),
                    TextSpan(
                      text: 'C',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: 'huch\n'),
                  ],
                ),
              ),
            ),
            Center(child: Image(image: AssetImage("assets/images/church.png"))),
            SizedBox(width: 50,),
            Center(
              child: Container(
                width: 400,
                height: 400,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25), // #00000040
                    blurRadius: 4,
                    spreadRadius: 0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 65),
                    child: Column(
                      children: [
                        const Text(
                          "sign in",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: textfieldmodel(
                            controller: Acontoller,
                            label: '',
                            hintText: 'Admin Login ',
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: textfieldmodel(
                            label: '',
                            hintText: 'Password',
                            controller: pcontoller,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 25),
                          child: SizedBox(
                            width: 440,
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shadowColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                backgroundColor: Colors.blue,
                              ),
                              onPressed: () {
                                if (Acontoller.text.isEmpty &&
                                    pcontoller.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Above field is empty"),
                                    ),
                                  );
                                } else {
                                  getCredentials();
                                }
                              },
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Spacer()
          ],
        ),
      ),
    );
  }

  TextField textfieldmodel({
    required String label,
    required String hintText,
    TextEditingController? controller,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelStyle: const TextStyle(
          color: Colors.black,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
        hintText: hintText,
        fillColor: const Color.fromARGB(255, 223, 246, 255),
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.black, width: 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.black, width: 0.6),
        ),
      ),
    );
  }
}
