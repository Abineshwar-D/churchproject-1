import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AnnonucementPage extends StatefulWidget {
  const AnnonucementPage({super.key});

  @override
  State<AnnonucementPage> createState() => _AnnonucementPageState();
}

class _AnnonucementPageState extends State<AnnonucementPage> {
  final Aname = TextEditingController();
  final DAName = TextEditingController();
  final Descontoller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 900;

    return Scaffold(
      body: Container(
        width: size.width,
        height: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFCFCFC),
          image: DecorationImage(
            opacity: 0.5,
            image: const AssetImage('assets/images/church.png'),
            fit: BoxFit.none,
            alignment: Alignment.topCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 50),
                child: Text(
                  "Announcements",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 21,
                  ),
                ),
              ),

              // Main Container
              Padding(
                padding: EdgeInsets.only(
                  top: 10,
                  left: isWeb ? 130 : 16,
                  right: isWeb ? 0 : 16,
                ),
                child: Container(
                  width: isWeb ? 700 : double.infinity,
                  height: isWeb ? 500 : null,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row for Web, Column for Mobile
                        isWeb
                            ? Row(
                                children: [
                                  SizedBox(
                                    width: 300,
                                    height: 47,
                                    child: fixedTextField(
                                      "Announcement",
                                      controller: Aname,
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  SizedBox(
                                    width: 300,
                                    height: 47,
                                    child: fixedTextField(
                                      "Date of Announcement",
                                      controller: DAName,
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  fixedTextField(
                                    "Announcement",
                                    controller: Aname,
                                  ),
                                  const SizedBox(height: 12),
                                  fixedTextField(
                                    "Date of Announcement",
                                    controller: DAName,
                                  ),
                                ],
                              ),

                        const SizedBox(height: 20),

                        // Description
                        SizedBox(
                          width: isWeb ? 625 : double.infinity,
                          height: isWeb ? 247 : 150,
                          child: fixedTextField2(
                            "Description",
                            controller: Descontoller,
                          ),
                        ),

                        // Buttons (same web layout, stacked for mobile)
                        Padding(
                          padding:
                              const EdgeInsets.only(right: 58, top: 20, bottom: 20),
                          child: isWeb
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: 140,
                                      height: 40,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                          ),
                                          foregroundColor:
                                              const Color(0xFF2DB4EB),
                                          side: const BorderSide(
                                              color: Color(0xFF2DB4EB)),
                                        ),
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("+ Upload"),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 100,
                                          height: 40,
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              foregroundColor:
                                                  const Color(0xFF2DB4EB),
                                              side: const BorderSide(
                                                  color: Color(0xFF2DB4EB)),
                                            ),
                                            onPressed: () => searchKey
                                                .currentState
                                                ?.updaetAnnouncement(),
                                            child: const Text("Cancel"),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        SizedBox(
                                          width: 100,
                                          height: 40,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              backgroundColor:
                                                  const Color(0xFF2DB4EB),
                                            ),
                                            onPressed: submitAnnouncement,
                                            child: const Text(
                                              "Submit",
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                           shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                          foregroundColor:
                                              const Color(0xFF2DB4EB),
                                          side: const BorderSide(
                                              color: Color(0xFF2DB4EB)),
                                        ),
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("+ Upload"),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                           shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                          foregroundColor:
                                              const Color(0xFF2DB4EB),
                                          side: const BorderSide(
                                              color: Color(0xFF2DB4EB)),
                                        ),
                                        onPressed: () => searchKey
                                            .currentState
                                            ?.updaetAnnouncement(),
                                        child: const Text("Cancel"),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                           shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                          backgroundColor:
                                              const Color(0xFF2DB4EB),
                                        ),
                                        onPressed: submitAnnouncement,
                                        child: const Text(
                                          "Submit",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Submit function
  Future<void> submitAnnouncement() async {
    try {
      if (DAName.text.isEmpty ||
          Descontoller.text.isEmpty ||
          Aname.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please Enter Above Fields!")),
        );
        return;
      }

      final firestore = FirebaseFirestore.instance;

      await firestore.collection("Announcements").add({
        'Announcement_name': Aname.text,
        'Date': DAName.text,
        'Description': Descontoller.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Announcement added successfully")),
      );

      Aname.clear();
      Descontoller.clear();
      DAName.clear();
      searchKey.currentState?.updaetAnnouncement();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Something went wrong")),
      );
    }
  }

  // Input field (no blue bg when focused)
  Widget fixedTextField(String hintText,
      {required TextEditingController controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)), // same as enabled
        ),
      ),
    );
  }

  // Large input field (no blue bg when focused)
  Widget fixedTextField2(String hintText,
      {required TextEditingController controller}) {
    return TextField(
      controller: controller,
      textAlignVertical: TextAlignVertical.top,
      maxLines: null,
      expands: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)), // same color
        ),
        contentPadding: const EdgeInsets.all(8),
      ),
    );
  }
}
