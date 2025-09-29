import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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

  Future<void> signInWithGoogle() async {
    try {
      GoogleAuthProvider googleProvider = GoogleAuthProvider();
      googleProvider.addScope('https://www.googleapis.com/auth/userinfo.email');
      googleProvider.setCustomParameters({'login_hint': 'user@example.com'});

      final UserCredential userCredential =
          await FirebaseAuth.instance.signInWithPopup(googleProvider);

      print("✅ Web Google Sign-In successful: ${userCredential.user?.email}");

      await saveLoginStatus();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Search()),
      );
    } catch (e) {
      print("❌ Google Sign-In failed: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Google Sign-In failed")),
        );
      }
    }
  }

  Future<void> saveLoginStatus() async {
    if (kIsWeb) {
      html.window.localStorage['isLoggedIn'] = 'logged';
      print("✅ Web: localStorage updated");
    } else {
      const storage = FlutterSecureStorage();
      await storage.write(key: 'isLoggedIn', value: 'logged');
      print("✅ Mobile: secure storage updated");
    }
  }

  Future<void> getCredentials() async {
    final snapshot =
        await firestore.collection("Admin").doc("credentials").get();

    final email = snapshot.data()?['email'];
    final pass = snapshot.data()?['password'];

    if (Acontoller.text == email && pcontoller.text == pass) {
      await saveLoginStatus();

      print("🔐 Login successful");

      Acontoller.clear();
      pcontoller.clear();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Search()),
      );
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Wrong Credentials")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          return Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color.fromARGB(255, 223, 246, 255),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------------- Left Panel (Only for Web/Desktop) ----------------
                if (!isMobile)
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.35,
                    height: MediaQuery.of(context).size.height,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: -50,
                          top: 110,
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.45,
                            height: MediaQuery.of(context).size.height,
                            child: Opacity(
                              opacity: 0.5,
                              child: Image.asset(
                                "assets/images/church.png",
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                              ),
                            ),
                          ),
                        ),
                        const Positioned(
                          top: 20,
                          left: 20,
                          child: Text(
                            "CSI\nKonganthanparai\nNorth\nChurch",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),

                SizedBox(width: isMobile ? 10 : 150),

                // ---------------- Login Card ----------------
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: isMobile
                                ? MediaQuery.of(context).size.width * 0.9
                                : 582,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFDFDFD),
                              border: Border.all(
                                color: const Color(0xFFD4F3FF),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x40000000),
                                  offset: Offset(0, 4),
                                  blurRadius: 4,
                                )
                              ],
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 30),
                                const Text(
                                  'Sign in',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 30,
                                  ),
                                ),
                                const SizedBox(height: 40),
                                textfieldmodel(
                                  controller: Acontoller,
                                  hintText: 'Admin Access Mail',
                                ),
                                const SizedBox(height: 15),
                                textfieldmodel(
                                  controller: pcontoller,
                                  hintText: 'Secret Key',
                                  isObsecure: true,
                                ),
                                const SizedBox(height: 25),
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      backgroundColor: const Color(0xFF2DB4EB),
                                    ),
                                    onPressed: () {
                                      if (Acontoller.text.isEmpty &&
                                          pcontoller.text.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text("Above field is empty"),
                                          ),
                                        );
                                      } else {
                                        getCredentials();
                                      }
                                    },
                                    child: const Text(
                                      "SIGN IN",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 15),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // ---------------- Google Sign-In ----------------
                         // ---------------- Google Sign-In ----------------
              SizedBox(
                width: isMobile
                    ? MediaQuery.of(context).size.width * 0.9
                    : 325,
                height: 52,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: signInWithGoogle,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/google.webp", // your local Google logo
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Sign in with Google",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

                                    
                      
                        ],
                      ),
                    ),
                  ),
                ),

                if (!isMobile) const Spacer(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget textfieldmodel({
    required String hintText,
    TextEditingController? controller,
    bool isObsecure = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: TextField(
        obscureText: isObsecure,
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Color(0xFF919191), fontSize: 15),
          fillColor: const Color(0xFFEDFAFF),
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Color(0xFFE8E8E8), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Color(0xFFE8E8E8), width: 1),
          ),
        ),
      ),
    );
  }
}
