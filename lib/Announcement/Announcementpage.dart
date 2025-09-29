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
          color: Color(0xFFFCFCFC),
          image: DecorationImage(
            opacity: 0.5,
            image: AssetImage('assets/images/church.png'),
            fit: BoxFit.none,
            alignment: Alignment.topCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 50,left: 50),
              child: Text("Announcements",style: TextStyle(
                color: Colors.black,fontWeight: FontWeight.w500,fontSize: 21
              ),),

            
            ),
            Padding(
              padding: EdgeInsets.only(top: 10,left: 130),
              child: Container(
                width: 700,
                height: 500,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.7)),
                child: Padding(
                  padding: EdgeInsets.only(top: 20,left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                            SizedBox(
                        width: 300,
                   height: 47,
                       child: TextField(
                               decoration: InputDecoration(
                                 enabledBorder: const OutlineInputBorder(
                                     borderSide: BorderSide(color: Color(0xFFCACACA))),
                                 focusedBorder: const OutlineInputBorder(
                                     borderSide: BorderSide(color: Color(0xFFCACACA))),
                                 hintText: "Announcement",
                                 hintStyle: const TextStyle(
                                     color: Color(0xFFACACAC),
                                     fontSize: 12,
                                     fontWeight: FontWeight.w400),
                               ),
                             ),
                     ),
                       
                       SizedBox(width: 20,),
                         SizedBox(
                        width: 300,
                   height: 47,
                       child: TextField(
                               decoration: InputDecoration(
                                 enabledBorder: const OutlineInputBorder(
                                     borderSide: BorderSide(color: Color(0xFFCACACA))),
                                 focusedBorder: const OutlineInputBorder(
                                     borderSide: BorderSide(color: Color(0xFFCACACA))),
                                 hintText: "Date of Announcement",
                                 hintStyle: const TextStyle(
                                     color: Color(0xFFACACAC),
                                     fontSize: 12,
                                     fontWeight: FontWeight.w400),
                               ),
                             ),
                     ),
                       
                        ],
                      ),

                      SizedBox(height: 20,),


                            SizedBox(
                    width: 625,
                    height: 247,
  child: TextField(
    textAlignVertical: TextAlignVertical.top, 
    maxLines: null, // allows it to expand vertically
    expands: true,  // fills the parent height
    decoration: InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFCACACA)),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFCACACA)),
      ),
      hintText: "Description",
      hintStyle: TextStyle(
        color: Color(0xFFACACAC),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      contentPadding: EdgeInsets.all(8), // optional
    ),
  ),
),


  // ---------------- Buttons ----------------
                    Padding(

                      padding: EdgeInsets.only(right: 58,top: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                        SizedBox(
                                width: 140,
                                height: 40,
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    foregroundColor: const Color(0xFF2DB4EB),
                                    side: const BorderSide(color: Color(0xFF2DB4EB)),
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child:    Text("+ Upload"),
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
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    foregroundColor: const Color(0xFF2DB4EB),
                                    side: const BorderSide(color: Color(0xFF2DB4EB)),
                                  ),
                                  onPressed: () =>searchKey.currentState?.updaetAnnouncement() ,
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
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    backgroundColor: const Color(0xFF2DB4EB),
                                  ),
                                  onPressed: () {
                                    
                                  },
                                  child: const Text(
                                    "Submit",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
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
    );
  }

  // Build buttons for both Web and Mobile
  List<Widget> buildButtons({double verticalSpacing = 0}) {
    return [
      ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[350],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3),
          ),
          elevation: 6,
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add, color: Colors.black),
            SizedBox(width: 8),
            Text(
              "Upload",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      SizedBox(width: verticalSpacing == 0 ? 20 : 0, height: verticalSpacing),
      ElevatedButton(
        onPressed: () {
          Aname.clear();
          DAName.clear();
          Descontoller.clear();
          searchKey.currentState?.updaetAnnouncement();
        },
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3),
          ),
          elevation: 5,
          side: const BorderSide(color: Colors.blue, width: 1),
        ),
        child: const Text(
          "Cancel",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      SizedBox(width: verticalSpacing == 0 ? 25 : 0, height: verticalSpacing),
      ElevatedButton(
        onPressed: () async {
          try {
            if (DAName.text.isEmpty ||
                Descontoller.text.isEmpty ||
                Aname.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Please Enter Above Fields!"),
                ),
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
              const SnackBar(
                content: Text("Announcement added successfully"),
              ),
            );

            Aname.clear();
            Descontoller.clear();
            DAName.clear();
            searchKey.currentState?.updaetAnnouncement();
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Something went wrong"),
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3),
          ),
          elevation: 5,
          side: const BorderSide(color: Colors.blue, width: 1),
        ),
        child: const Text(
          "SUBMIT",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ];
  }

  // Responsive text field
  Widget fixedTextField(String hintText,
      {required TextEditingController controller, required bool isWeb}) {
    return SizedBox(
      width: isWeb ? 300 : double.infinity,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Colors.black, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black, width: 1.5),
          ),
        ),
      ),
    );
  }

  // Responsive large text field
  Widget fixedTextField2(String hintText,
      {required TextEditingController controller, required bool isWeb}) {
    return SizedBox(
      width: isWeb ? 650 : double.infinity,
      child: TextField(
        maxLines: 9,
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          alignLabelWithHint: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Colors.black, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black, width: 1.5),
          ),
        ),
      ),
    );
  }
}
