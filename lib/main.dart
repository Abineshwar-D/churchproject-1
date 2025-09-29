// ignore_for_file: prefer_const_constructors
import 'package:churchproject/Login.dart';
import 'package:churchproject/firebase_options.dart';
import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:html' as html;



Future<bool> checkLoginStatus() async {
  if (kIsWeb) {
    final user = FirebaseAuth.instance.currentUser;
    return user != null;
  } else {
    // On mobile → use secure storage
    const storage = FlutterSecureStorage();
    final status = await storage.read(key: 'isLoggedIn');
    print("📱 Mobile login status: $status");
    return status == 'logged';
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  bool isLoggedIn = await checkLoginStatus();

  runApp(MaterialApp(
    theme: ThemeData(
      textTheme: GoogleFonts.interTextTheme(),
    ),
    home: isLoggedIn ?  Search() : const Login(),
    debugShowCheckedModeBanner: false,
  ));
}



class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        body: Stack(
      // ignore: prefer_const_literals_to_create_immutables
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          // ignore: prefer_const_literals_to_create_immutables
          children: [
            SizedBox(
              width: 450,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 40,
                width: 500,
                child: TextField(
                  keyboardType: TextInputType.text,
                  cursorColor: Colors.black,
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search",
                      filled: true,
                      fillColor: Colors.grey.withOpacity(0.2),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none)
                          ),
                ),
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.notifications_active),
                    color: Colors.lightBlue),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.account_circle, color: Colors.lightBlue),
                )
              ],
            ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 70.0),
            child: Container(
              width: size.width,
              height: size.height,
              decoration: BoxDecoration(
                 color: Colors.grey.withOpacity(0.1),
              ),
            )
          ),
        ),
        Positioned(
          top: 100,
          left: 350,
          child: Row(
            children: [
                Container(
                    height: 70,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.black
                      ),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Total church \n members"),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("500"),
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ],
    ));
  }
}
