import 'package:churchproject/Login.dart';
import 'package:churchproject/firebase_options.dart';
import 'package:churchproject/search.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:universal_html/html.dart' as html;
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
 
  
  final isLoggedIn = html.window.localStorage['isLoggedIn'] ?? '';
  print('Logged in from localStorage: $isLoggedIn');

  runApp(MyApp(isLogged: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final String isLogged;

  const MyApp({super.key, required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.interTextTheme(
          Theme.of(context).textTheme.apply(
                bodyColor: Colors.black, 
                displayColor: Colors.black,
              ),
        ),
      ),
      home:  Search() 
    );
  }
}
