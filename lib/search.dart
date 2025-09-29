import 'package:churchproject/Announcement/AnnonucementList.dart';
import 'package:churchproject/Announcement/Announcementpage.dart';
import 'package:churchproject/Announcement/DashBorad.dart';
import 'package:churchproject/Announcement/Members.dart';
import 'package:churchproject/Member_Display.dart';
import 'package:churchproject/Pendings/PendingPage.dart';
import 'package:churchproject/RealPending/PendingRealScreen.dart';
import 'package:churchproject/Update-Feilds/Update_feild.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/route_manager.dart';


  final GlobalKey<_SearchState> searchKey = GlobalKey<_SearchState>();

class Search extends StatefulWidget {
 Search({Key? key}) : super(key: searchKey);


  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  
  bool isShowOpen=true;

  final TextEditingController searchDobController = TextEditingController();
  bool showAnnouncement=true;
  bool showPendings=false;
  Widget page = Dashboard();
  int selectedIndex = 1;

  Widget menuItem(String title, int val, {required VoidCallback onTap}) {
    
    final width=MediaQuery.of(context).size.width;
    final height=MediaQuery.of(context).size.height;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        hoverColor: const Color.fromARGB(255, 223, 246, 255),
        child: SizedBox(
          height: 45,
          child: Container(
            width: 240,
            
            decoration: BoxDecoration(
              border: Border(right:BorderSide(
                width: val == selectedIndex?2:1,
                color: val == selectedIndex?Colors.blue:Colors.transparent)),
              color: val == selectedIndex
                  ? Colors.blue.withOpacity(0.1)
                  : Colors.transparent,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Text(
                title,
                style: const TextStyle(fontSize: 16,fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ),
    );
  }


  void updateState()
  {
    setState(() {
      isShowOpen=!isShowOpen;
      page=isShowOpen?ChurchMember():Members();
      
      debugPrint("isShowOpen is now: $isShowOpen");
    });
  }

  void updaetAnnouncement()
  {
      print("calledeq3");
    setState(() {
        showAnnouncement=!showAnnouncement;
        page=showAnnouncement?Annonucementlist():AnnonucementPage();
        
      debugPrint("isShowOpen is now: $isShowOpen");


    });
  }

  void updatePage(Widget pages, int index) {
    setState(() {
      
      selectedIndex = index;
      page = pages;
    });
  }


  void updateToPendingState(String i)
  {
      setState(() {
        showPendings=!showPendings;
        page=showPendings?PendingScreen(doc: i,):ChurchMember();
      });
  }
  void updateShowedit(String i)
  {
    setState(() {
       isShowOpen=!isShowOpen;
      page=isShowOpen?ChurchMember():UpdateFeild(i: i);
    });
  }
  
// Future<void> searchByDob() async {
//   final enteredDob = searchDobController.text.trim();
//   if (enteredDob.isEmpty) return;

//   final firestore = FirebaseFirestore.instance;

//   try {
//     // 🔎 Query all documents in "Details" subcollections
//     final query = await firestore.collectionGroup("Details").get();

//     // Filter locally by DOB
//     final results = query.docs
//         .where((doc) => doc.data()["DOB"] == enteredDob)
//         .toList(); // keep QueryDocumentSnapshot (not just data)

//     if (results.isEmpty) {
//       // No matches
//       showDialog(
//         context: context,
//         builder: (ctx) => AlertDialog(
//           title: Text("No Results"),
//           content: Text("No members found with DOB $enteredDob"),
//           actions: [
//             TextButton(onPressed: () => Navigator.pop(ctx), child: Text("OK"))
//           ],
//         ),
//       );
//     } else {
//       showDialog(
//         context: context,
//         builder: (ctx) => AlertDialog(
//           title: Text("Members with DOB $enteredDob"),
//           content: SizedBox(
//             width: 300,
//             child: ListView.builder(
//               shrinkWrap: true,
//               itemCount: results.length,
//               itemBuilder: (context, index) {
//                 final doc = results[index];
//                 final member = doc.data();
//                 final name = member["family_head_name"] ??
//                     member["spouse_name"] ??
//                     member["Name"] ??
//                     "Unknown";
//                 final dob = member["DOB"] ?? "-";

//                 return ListTile(
//                   title: Text(name),
//                   subtitle: Text("DOB: $dob"),
//                   trailing: IconButton(
//                     icon: Icon(Icons.edit, color: Colors.blue),
//                     onPressed: () async {
//                       Navigator.pop(ctx); // close dialog before editing
//                       await _editDobDialog(doc.reference, dob);
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//           actions: [
//             TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Close"))
//           ],
//         ),
//       );
//     }
//   } catch (e) {
//     print("Error searching by DOB: $e");
//   }
// }

// /// 📝 Function to edit DOB
// Future<void> _editDobDialog(
//     DocumentReference docRef, String currentDob) async {
//   final controller = TextEditingController(text: currentDob);

//   await showDialog(
//     context: context,
//     builder: (ctx) => AlertDialog(
//       title: Text("Edit DOB"),
//       content: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: "Enter new DOB",
//           hintText: "dd/mm/yyyy",
//         ),
//       ),
//       actions: [
//         TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Cancel")),
//         ElevatedButton(
//           onPressed: () async {
//             final newDob = controller.text.trim();
//             if (newDob.isNotEmpty) {
//               await docRef.update({"DOB": newDob});
//             }
//             Navigator.pop(ctx);
//           },
//           child: Text("Save"),
//         ),
//       ],
//     ),
//   );
// }

TextEditingController searchNameController = TextEditingController();

Future<void> searchByName() async {
  final enteredName = searchNameController.text.trim();
  if (enteredName.isEmpty) return;

  final firestore = FirebaseFirestore.instance;

  try {
    final query = await firestore.collection("church_members").get();

    List<Map<String, dynamic>> matches = [];

    for (var doc in query.docs) {
      Map<String, dynamic> data = doc.data();

      // loop all fields dynamically
      for (var entry in data.entries) {
        if (entry.value.toString().toLowerCase() == enteredName.toLowerCase()) {
          matches.add({
            "familyId": doc.id,
            "field": entry.key,
            "value": entry.value,
          });
        }
      }
    }

  if (matches.isEmpty) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text("No Results"),
      content: Text("No members found with name $enteredName"),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("OK"))
      ],
    ),
  );
} else {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text("Member Detail:"),
      content: SizedBox(
        width: 600,
        height: 500,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: matches.length,
          itemBuilder: (context, index) {
            final match = matches[index];
            return ListTile(
              title: Text(match["value"]),
              subtitle: Text(
                "Family: ${match["familyId"]}, Field: ${match["field"]}",
              ),
              trailing: IconButton(
                icon: Icon(Icons.edit, color: Colors.blue),
                onPressed: () async {
                  Navigator.pop(ctx); // close dialog before edit
                  await _editMemberFieldDialog(
                    match["familyId"],
                    match["field"],
                    match["value"],
                  );
                },
              ),
            );
          },
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Close"))
      ],
    ),
  );
}

  } catch (e) {
    print("Error searching by name: $e");
  }
}
Future<void> _editMemberFieldDialog(
    String familyId, String field, String currentValue) async {
  final controller = TextEditingController(text: currentValue);
  final firestore = FirebaseFirestore.instance;

  await showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text("Edit $field"),
      content: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: "Enter new value",
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Cancel")),
        ElevatedButton(
          onPressed: () async {
            final newValue = controller.text.trim();
            if (newValue.isNotEmpty) {
              await firestore
                  .collection("church_members")
                  .doc(familyId)
                  .update({field: newValue});
            }
            Navigator.pop(ctx);
          },
          child: Text("Save"),
        ),
      ],
    ),
  );
}


// Add this inside your State class
List<Map<String, dynamic>> searchResult = [];

Future<void> liveSearchByName(String input) async {
  final enteredName = input.trim();
  if (enteredName.isEmpty) {
    setState(() {
      searchResult.clear();
    });
    return;
  }

  final firestore = FirebaseFirestore.instance;

  try {
    final query = await firestore.collection("church_members").get();

    List<Map<String, dynamic>> matches = [];

    for (var doc in query.docs) {
      Map<String, dynamic> data = doc.data();

      for (var entry in data.entries) {
        if (entry.value
            .toString()
            .toLowerCase()
            .contains(enteredName.toLowerCase())) {
          matches.add({
            "familyId": doc.id,
            "field": entry.key,
            "value": entry.value,
          });
        }
      }
    }

    setState(() {
      searchResult = matches;
    });
  } catch (e) {
    print("Error live searching: $e");
  }
}



@override
Widget build(BuildContext context) {
  bool isMobile = MediaQuery.of(context).size.width < 800;

  return Scaffold(
    
    drawer: isMobile
        ? Drawer(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                menuItem("Dashboard", 1, onTap: () {
                  Navigator.pop(context);
                  updatePage(Dashboard(), 1);
                }),
                menuItem("Church Members", 2, onTap: () {
                  setState(() {
                    updatePage(isShowOpen ? ChurchMember() : Members(), 2);
                  });
                  Navigator.pop(context);
                }),
                menuItem("Official members", 3, onTap: () {
                  updatePage(OnWaiting(), 3);
                  Navigator.pop(context);
                }),
                menuItem("Announcements", 4, onTap: () {
                  updatePage(Annonucementlist(), 4);
                  Navigator.pop(context);
                }),
                menuItem("Offerings", 5, onTap: () {
                  updatePage(OnWaiting(), 5);
                  Navigator.pop(context);
                }),
                menuItem("Pendings", 6, onTap: () {
                  updatePage(PendingTablePage(), 6);
                  Navigator.pop(context);
                }),
                menuItem("Pastorare churches", 7, onTap: () {
                  updatePage(OnWaiting(), 7);
                  Navigator.pop(context);
                }),
              ],
            ),
          )
        : null,
    appBar: isMobile
        ? AppBar(
            backgroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.black),
            elevation: 0,
            title: const Text("CSI Church Dashboard",
                style: TextStyle(color: Colors.black)),
          )
        : null,
        backgroundColor: Colors.white,
    body: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// --- Sidebar (desktop only) ---
        if (!isMobile)
          SizedBox(
            width: 240,
            child: Padding(
              padding: const EdgeInsets.only(left: 20, top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 20, color: Colors.black),
                      children: [
                        TextSpan(
                            text: 'C',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: 'SI\n'),
                        TextSpan(
                            text: 'K',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: 'onganthanparai\n'),
                        TextSpan(
                            text: 'N',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: 'orth\n'),
                        TextSpan(
                            text: 'C',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: 'huch\n'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  menuItem("Dashboard", 1, onTap: () {
                    updatePage(Dashboard(), 1);
                  }),
                  menuItem("Church Members", 2, onTap: () {
                    setState(() {
                      updatePage(isShowOpen ? ChurchMember() : Members(), 2);
                    });
                  }),
                  menuItem("Official members", 3, onTap: () {
                    updatePage(OnWaiting(), 3);
                  }),
                  menuItem("Announcements", 4, onTap: () {
                    updatePage(Annonucementlist(), 4);
                  }),
                  menuItem("Offerings", 5, onTap: () {
                    updatePage(OnWaiting(), 5);
                  }),
                  menuItem("Pendings", 6, onTap: () {
                       updatePage(PendingTablePage(), 6);
                  
                  }),
                  menuItem("Pastorare churches", 7, onTap: () {
                    updatePage(OnWaiting(), 7);
                  }),
                ],
              ),
            ),
          ),

        /// --- Main content area ---
        Expanded(
          child: Column(
            children: [
              /// --- Top bar (desktop) ---
              if (!isMobile)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Spacer(),

                      /// Search bar (desktop)
                      Container(
                        width: 500,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                          color: Color(0xFFEFEFEF)
                            )
                        ),
                        child: TextField(
                          controller: searchNameController,
                          decoration: InputDecoration(
                            focusedBorder: const OutlineInputBorder(
                                borderSide:
                                    BorderSide.none),
                            enabledBorder: const OutlineInputBorder(
                                borderSide:
                                    BorderSide.none),
                            labelText: "Search",
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: searchByName,
                            ),
                          ),
                          onChanged: liveSearchByName,
                        ),
                      ),

                      Spacer(),

                      /// Notifications + Account
                      Row(
                        children: [
                          const Icon(Icons.notification_add_outlined,
                              color: Colors.blue),
                          const SizedBox(width: 20),
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text("Account Info"),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: const [
                                      Text("Username: Kncadmin"),
                                      SizedBox(height: 15),
                                      Text("Role: Admin"),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx),
                                      child: const Text("OK"),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Icon(Icons.account_circle_outlined,
                                color: Colors.blue),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              /// --- Search bar for mobile ---
              if (isMobile)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Container(
                    decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                          color: Color(0xFFEFEFEF)
                            )
                        ),
                    child: TextField(
                      controller: searchNameController,
                      decoration: InputDecoration(
                        focusedBorder: const OutlineInputBorder(
                            borderSide:
                                BorderSide.none
                    ),
                        enabledBorder: const OutlineInputBorder(
                            borderSide:
                                BorderSide.none),
                        labelText: "Search.......",
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: searchByName,
                        ),
                      ),
                      onChanged: liveSearchByName,
                    ),
                  ),
                ),

              /// Live search dropdown (both mobile + desktop)
              if (searchResult.isNotEmpty)
                Container(
                  width: isMobile ? double.infinity : 400, // 👈 responsive
                  constraints: const BoxConstraints(maxHeight: 200),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black26),
                    color: Colors.white,
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: searchResult.length,
                    itemBuilder: (context, index) {
                      final item = searchResult[index];
                      return ListTile(
                        dense: true,
                        title: Text(item["value"]),
                        subtitle: Text(
                            "Family: ${item["familyId"]}, Field: ${item["field"]}"),
                        onTap: () {
                          searchNameController.text = item["value"];
                          setState(() {
                            searchResult.clear();
                          });
                        },
                      );
                    },
                  ),
                ),

              /// --- Dynamic Page ---
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/church.png"),
                    ),
                  ),
                  child: Padding(
                    padding:EdgeInsets.only(top: 20),
                    child: page,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

}



// class Dashboard extends StatefulWidget {
//    Dashboard({super.key});

//   @override
//   State<Dashboard> createState() => _DashboardState();
// }

// class _DashboardState extends State<Dashboard> {
//       int memberCount = 0; 
//         List<String> AnnouncementName = [];
//   List<String> AnnouncementDate = [];
//   List<String> AnnouncementDesc = [];

//   List<String> familyno = [];
//   @override
//   void initState() {
//     super.initState();
//     fetchMemberCount();
//      getdata();
//   }
//   getdata() async {
//     final firestore = FirebaseFirestore.instance;
    
//     final alldoc=await firestore.collection('church_members').get();
//      for(var doc in alldoc.docs)
//     {
//       setState(() {
//         familyno.add(doc.id);
//       });
//       print(doc.data()['familyhead']);
//     }
//     final res = await firestore.collection("Announcements").get();

//     for (var data in res.docs) {
//       AnnouncementName.add(data.data()['Announcement_name']);
//       AnnouncementDate.add(data.data()['Date']);
//       AnnouncementDesc.add(data.data()['Description']);
//     }

//     setState(() {});
//   }

// Future<void> fetchMemberCount() async {
//  final snapshot = await FirebaseFirestore.instance
//   .collectionGroup('Details')
//   .get();

// final familyIds = snapshot.docs
//   .map((doc) => doc.reference.parent.parent!.id) 
//   .toSet(); 

//   setState(() {
//     memberCount=familyIds.length;
//   });

// }


//   Widget innerbox(String title, String? count, {bool isshow = false, bool showContainer=false ,bool spacerr=false}) {
//     return Container(
//       width: 250,
//       alignment: Alignment.center,
//       height: 100,
//       decoration: BoxDecoration(
//         color:Colors.white.withOpacity(0.3),
//         border: Border.all(color: Color(0xFF2EB4EB)
// , width: 1),
//         borderRadius: BorderRadius.circular(4),
//       ),
    
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(title,textAlign: TextAlign.center,
//                 style: const TextStyle(
//                     fontSize: 14, fontWeight: FontWeight.bold)),
//                       spacerr ?Spacer():SizedBox(),
        
//                       showContainer ?Container(
//                             height: 35,
//                             width: 1,
//                             color: Colors.black.withOpacity(0.6),
//                           ):SizedBox(),
        
//                            spacerr ?Spacer():SizedBox(),
        
                    
                           
                         
//             if (isshow)
//               Text(count ?? "",textAlign: TextAlign.center,
//                   style:
//                       const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        
        
                    
//           ],
//         ),
//       ),
//     );
//   }

//   Widget longinnerbox(String name, String time, String name2, String date) {
//     return Container(
//       width: 250,
//       height: 100,
//       decoration: BoxDecoration(
//         border: Border.all(width: 0.5,color: Colors.black),
//           borderRadius: BorderRadius.circular(5),
//         color: Colors.white.withOpacity(0.7)
//         ),
//       padding: const EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(name,
//                   style: const TextStyle(
//                       fontSize: 14, fontWeight: FontWeight.bold)),
//               Text(time,
//                   style: const TextStyle(
//                       fontSize: 10, fontWeight: FontWeight.bold)),
//             ],
//           ),
//           Text(name2,
//               style:
//                   const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 5),
//           Text(date,
//               style:
//                   const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }

//     Widget longinnerbox2(String name, String date,{bool isshow=false}) {
//     return Container(
//       margin: EdgeInsets.all(8),
//       width: 250,
//       decoration: BoxDecoration(
//         borderRadius:  BorderRadius.circular(5),
//         border: Border.all(
//           width: 1,
//           color: Colors.black
//         ),
//       color: Colors.white.withOpacity(0.7)),
//       padding: const EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [

//                isshow?Text("A.name :"):SizedBox(),
//               Text(name,
//                   style: const TextStyle(
//                       fontSize: 14, fontWeight: FontWeight.bold)),
//             ],
//           ),
//           const SizedBox(height: 5),
//           Row(
//             children: [
//                  isshow?Text("A.Date  :"):SizedBox(),
//               Text(date,
//                   style:
//                       const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }  

//     Widget longinnerbox3(String name) {
//     return Expanded(
//       child: Container(
//         width: 250,
        
//         height: 50,
//         margin: EdgeInsets.symmetric(horizontal: 8),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.black),
//           borderRadius: BorderRadius.all(Radius.circular(5)),
//          color: Colors.white.withOpacity(0.7)
//           ),
//         padding: const EdgeInsets.all(10),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(name,
//                     style: const TextStyle(
//                         fontSize: 14, fontWeight: FontWeight.bold)),
//               ],
//             ),
//             const SizedBox(height: 5),
           
//           ],
//         ),
//       ),
//     );
//   }  

// Widget build(BuildContext context) {
//   return LayoutBuilder(builder: (context, constraints) {
//     bool isMobile = constraints.maxWidth < 800;

//     return SingleChildScrollView(
    
//       child: isMobile
//           ? Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 buildColumn1(),
//                 const SizedBox(height: 30), // spacing between blocks
//                 buildColumn2(),
//                 const SizedBox(height: 30),
//                 buildColumn3(),
//                 const SizedBox(height: 30),
//                 buildColumn4(),
//               ],
//             )
//           : Container(
//             child: Padding(
//               padding: const EdgeInsets.all(30.0),
//               child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     buildColumn1(),
//                     const SizedBox(width: 30),
//                     buildColumn2(),
//                     const SizedBox(width: 30),
//                     buildColumn3(),
//                     const SizedBox(width: 30),
//                     buildColumn4(),
//                   ],
//                 ),
//             ),
//           ),
//     );
//   });
// }

// Widget buildColumn1() {

//       return Column(
//         children: [
//           innerbox("Total Church Members",familyno.length.toString(), isshow: true,showContainer: true,spacerr: true),
//           const SizedBox(height: 20),
//           innerbox("Rev. jebaraj Gnanaswamy \n Pastorate Chairman", "", isshow: true),
//           const SizedBox(height: 20),
//           buildRecentOfferings2("Announcements"),
//         ],
//       );
  
// }


// Widget buildColumn2() {
//   return Column(
//     children: [
//       innerbox("Number of  \nOfficial Members", "0", isshow: true,showContainer: true,spacerr: true),
//       const SizedBox(height: 20),
//       innerbox("Benny Joseph \n Pastorate Cathehist ", "", isshow: true),
//       const SizedBox(height: 20),
//       buildRecentOfferings3("Prayer Request"),
//     ],
//   );
// }

// Widget buildColumn3() {
//   return Column(
//     children: [
//       innerbox("Number of \nPastorate", "0", isshow: true,showContainer: true,spacerr: true),
//       const SizedBox(height: 20),
//       innerbox("Robinson \n Church Staff", "", isshow: true),
//       const SizedBox(height: 20),
//       buildRecentOfferings4("Prayer Pointes"),
//     ],
//   );
// }

// Widget buildColumn4() {
//   return Column(
//     children: [
//       buildRecentOfferings(),
//     ],
//   );
// }

// Widget buildRecentOfferings() {
//   return Container(
//     width: 250,
//     height: 600,
//     decoration: BoxDecoration(
//        color:Colors.white.withOpacity(0.3),
//       border: Border.all(color: Color(0xFF2EB4EB),
//  width: 1),
//       borderRadius: BorderRadius.circular(4),
//     ),
//     child: Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: EdgeInsets.only(top: 10,left: 5),
//             child: Text("Recent Offerings",
//                 style: TextStyle(fontWeight: FontWeight.bold)),
//           ),
//           SizedBox(height: 20,),
//           longinnerbox("Offering 6", "10:00 AM", "John", "01/01/2025"),
//           SizedBox(height: 15),
//           longinnerbox("Offering 2", "11:00 AM", "David", "02/01/2025"),
//           SizedBox(height: 12),
          
//           longinnerbox("Offering 2", "11:00 AM", "David", "02/01/2025"),
//         ],
//       ),
//     ),
//   );
// }

//  Widget buildRecentOfferings2(String title) {
//   return Container(
//     width: 250,
//     height: 380,
//     decoration: BoxDecoration(
//        color:Colors.white.withOpacity(0.3),
//       border: Border.all(color: Color(0xFF2EB4EB)
// , width: 1),
//       borderRadius: BorderRadius.circular(4),
//     ),
//     child: SingleChildScrollView(
//       child: Column(
//         children: [
//            Padding(
//             padding: EdgeInsets.all(23),
//             child: Text(title,
//                 style: TextStyle(fontWeight: FontWeight.bold)),
//           ),
//           SizedBox(height: 18,),

//           for(int i=0;i<AnnouncementName.length;i++)
//             longinnerbox2(AnnouncementName[i], AnnouncementDate[i],isshow: true)


         

//         ],
//       ),
//     ),
//   );
// }

//  Widget buildRecentOfferings3(String title) {
//   return Container(
//     width: 250,
//     height: 380,
//     decoration: BoxDecoration(
//       color:Colors.white.withOpacity(0.3),

//       border: Border.all(color: Color(0xFF2EB4EB)
// , width: 1),
//       borderRadius: BorderRadius.circular(4),
//     ),
//     child: Column(
//       children: [
//          Padding(
//           padding: EdgeInsets.all(23),
//           child: Text(title,
//               style: TextStyle(fontWeight: FontWeight.bold)),
//         ),
//         SizedBox(height: 18,),
//         longinnerbox2("Prayer for my life", "Mr.johnson"),
//          SizedBox(height: 15),
//         longinnerbox2("Request goes here",  "Name of the Person"),
//            SizedBox(height: 15),
//            longinnerbox2("Request goes here",  "Name of the person"),
//            SizedBox(height: 12),
    
//       ],
//     ),
//   );
// }

//  Widget buildRecentOfferings4(String title) {
//   return Container(
//     width: 250,
//     height: 380,
//     decoration: BoxDecoration(
//      color:Colors.white.withOpacity(0.3),
//       border: Border.all(color: Color(0xFF2EB4EB)
// , width: 1),
//       borderRadius: BorderRadius.circular(4),
//     ),
//     child: Column(
//       children: [
//          Padding(
//           padding: EdgeInsets.symmetric(vertical: 10),
//           child: Text(title,
//               style: TextStyle(fontWeight: FontWeight.bold)),
//         ),
//         SizedBox(height: 18,),
//         longinnerbox3("Prayer for indian Youth"),
//          SizedBox(height: 12),
//         longinnerbox3("point 2"),
//            SizedBox(height: 12),
//            longinnerbox3("point 3"),
//             SizedBox(height: 12),
//              longinnerbox3("point 4"),
//              SizedBox(height: 12),
//               longinnerbox3("point 5"),
//               SizedBox(height: 12),
    
//       ],
//     ),
//   );
// }
// }




//second page******
// class Members extends StatefulWidget {

//    Members({super.key});

//   @override
//   State<Members> createState() => _MembersState();
// }

// class _MembersState extends State<Members> {


    

//     final family_n0=TextEditingController();
//     final family_head=TextEditingController();
//     final contact_no=TextEditingController();
//     final date_of_birth=TextEditingController();
//     final date_of_joining=TextEditingController();
//     final baptism_date=TextEditingController();
//     final community_date=TextEditingController();
//     final marriage_date=TextEditingController();


//     //spose datails

//     final name=TextEditingController();
//     final date_of_birth2=TextEditingController();
//     final community_date2=TextEditingController();
//     final baptism_date2=TextEditingController();
//     final marriage_date2=TextEditingController();

//       List<int> add=[1];
//       List<Map<String, TextEditingController>> familyControllers = [];
      
//     final firsestore=FirebaseFirestore.instance;

//       int count=1;

// // void printFamilyData()  async{


// // try {
// //   await firsestore
// //       .collection("church_members")
// //       .doc(family_n0.text.trim().isEmpty ? 'unknown_family' : family_n0.text.trim())
// //       .collection("Details")
// //       .doc("Familyhead")
// //       .set({
// //     'family_number': family_n0.text.trim().isEmpty ? '' : family_n0.text.trim(),
// //     'family_head_name': family_head.text.trim().isEmpty ? '' : family_head.text.trim(),
// //     'contact_number': contact_no.text.trim().isEmpty ? '' : contact_no.text.trim(),
// //     'Date_of_joining': date_of_joining.text.trim().isEmpty ? '' : date_of_joining.text.trim(),
// //     'DOB': date_of_birth.text.trim().isEmpty ? '' : date_of_birth.text.trim(),
// //     'Baptism_date': baptism_date.text.trim().isEmpty ? '' : baptism_date.text.trim(),
// //     'Communion_date': community_date.text.trim().isEmpty ? '' : community_date.text.trim(),
// //     'Marriage_date': marriage_date.text.trim().isEmpty ? '' : marriage_date.text.trim(),
// //   });

// //   // // Save Spouse
// //   // await firsestore
// //   //     .collection("church_members")
// //   //     .doc(family_n0.text.trim().isEmpty ? 'unknown_family' : family_n0.text.trim())
// //   //     .collection("Details")
// //   //     .doc('spouse')
// //   //     .set({
// //   //   'spouse_name': name.text.trim().isEmpty ? '' : name.text.trim(),
// //   //   'DOB': date_of_birth2.text.trim().isEmpty ? '' : date_of_birth2.text.trim(),
// //   //   'Communion_date': community_date2.text.trim().isEmpty ? '' : community_date2.text.trim(),
// //   //   'Baptism_date': baptism_date2.text.trim().isEmpty ? '' : baptism_date2.text.trim(),
// //   //   'Marriage_date': marriage_date2.text.trim().isEmpty ? '' : marriage_date2.text.trim(),
// //   // });

// //   // // Save Family Members
// //   // for (int i = 0; i < familyControllers.length; i++) {
// //   //   final member = familyControllers[i];

// //   //   await firsestore
// //   //       .collection("church_members")
// //   //       .doc(family_n0.text.trim().isEmpty ? 'unknown_family' : family_n0.text.trim())
// //   //       .collection("Details")
// //   //       .doc("Family member ${i + 1}")
// //   //       .set({
// //   //     'Name': member['name']?.text.trim().isEmpty ?? true ? '' : member['name']!.text.trim(),
// //   //     'DOB': member['dob']?.text.trim().isEmpty ?? true ? '' : member['dob']!.text.trim(),
// //   //     'Communion_date': member['communityDate']?.text.trim().isEmpty ?? true ? '' : member['communityDate']!.text.trim(),
// //   //     'Baptism_date': member['baptismDate']?.text.trim().isEmpty ?? true ? '' : member['baptismDate']!.text.trim(),
// //   //   });
// //   // }


// // } catch (e) {
// //   print("Error saving data: $e");
// // }

// // }

// void saveFamilyDataSimple() async {
//   final firestore = FirebaseFirestore.instance;
//   final familyId = family_n0.text.trim().isEmpty ? 'unknown_family' : family_n0.text.trim();

//   try {
//     // Prepare the map for the document
//     Map<String, dynamic> familyData = {};

//     // 1️⃣ Family Head
//     familyData['familyhead'] = family_head.text.trim();

//     // 2️⃣ Spouse
//     familyData['spouse'] = name.text.trim();

//     // 3️⃣ Family Members dynamically
//     for (int i = 0; i < familyControllers.length; i++) {
//       final member = familyControllers[i];
//       familyData['familymember${i + 1}'] = member['name']?.text.trim() ?? '';
//     }

//     // Save everything in a single document
//     await firestore.collection("church_members").doc(familyId).set(familyData);

//     print("Family data saved successfully!");
//   } catch (e) {
//     print("Error saving family data: $e");
//   }
// }



//       void addIndex()
//       {
//        setState(() {
//         familyControllers.add({
        
//       'name': TextEditingController(),
//       'dob': TextEditingController(),
//       'communityDate': TextEditingController(),
//       'baptismDate': TextEditingController(),
//     });
         
//        });
//       }
//   @override
//   Widget build(BuildContext context) {


    
 

//     final width=MediaQuery.of(context).size.width;
    
//     final height=MediaQuery.of(context).size.height;

//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.only(top:60,left:60,right: 50),
//           child: Container(//body container**
//           width: width,
//            decoration: BoxDecoration(
//   image: DecorationImage(
//     image: AssetImage("assets/images/church.png"),
//     fit: BoxFit.cover, // fills width & height proportionally
//   ),
// ),

//           child: Container(
//             color: Colors.white,
//             child: Column(  //c1**
//               crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                          Padding(//c1//title**
//                            padding: const EdgeInsets.symmetric(vertical: 30,horizontal: 50),
//                            child: Text("Family Head Details:",style: TextStyle(fontSize: 16,fontWeight:FontWeight.bold,color: Colors.black),),
//                          ),//c1//title*
            
//                          Row(//c1//r1**
//                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                            children: [
//                              row1("Family Number",TextInputType.text, controller: family_n0),
//                              row1("Family Head Name",TextInputType.text, controller: family_head),
//                              Expanded(child: row1("Contact Number",TextInputType.number, controller: contact_no)),
//                            ],
//                          ),//c1//r1*
            
//                          SizedBox(height: 10,),
            
//                          Row(//c1//r2**
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             row1("Date of Joining",TextInputType.number, controller: date_of_joining),
//                                row1("Date of  Birth",TextInputType.number, controller: date_of_birth),
//                             Expanded(child: row1("Baptism Date", TextInputType.number, controller: baptism_date)),
//                           ],
//                          ),//c1//r2*
            
//                          Row(//c1//r3**
//                            children: [
                            
//                             row1("Communion Date",TextInputType.number, controller: community_date),
//                             row1("Marriage Date",TextInputType.text, controller: marriage_date),
//                            ],
//                          ),//c1//r3*
//                        Padding(//c1//title2**
//                            padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 50),
//                            child: Text("Spouse Details:",style: TextStyle(fontSize: 16,fontWeight:FontWeight.bold,color: Colors.black),),
//                          ),//c1//title2*
            
//                          Row(//c1//title2//r1**
//                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                                row1("Name",TextInputType.text, controller:name),
//                                row1("Date of Birth", TextInputType.number, controller:date_of_birth2),
//                                Expanded(child: row1("Communion Date",TextInputType.number, controller: community_date2)),
//                           ],
//                          ),//c1//title2//r1*
            
//                          Row(//c1//title2//r2
//                           children: [
//                               row1("Baptism Date",TextInputType.number, controller: baptism_date2),
//                               row1("Marriage Date",TextInputType.number, controller: marriage_date2),
//                           ],
//                          ),//c1//title2//r2
            
            
            
//                          Padding(
//                            padding:  EdgeInsets.symmetric(vertical: 20,horizontal: 20),
//                            child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
                            
//                              children: [
            
            
//                               //start of Listview for family members textfeild build
            
                              
//                                             ListView.separated(
//                                               separatorBuilder: (context, index) => SizedBox(height: 30,),
//                       shrinkWrap: true,
//                       itemCount: familyControllers.length,
//                       itemBuilder: (_, index) {
//                         final member = familyControllers[index];
//                         return Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
            
                            
//                                Text("Family Members Details ${index+1}:",style: TextStyle(
//                                 fontWeight: FontWeight.bold
//                                ),),
//                                SizedBox(height: 20,),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Family_members_Builder_Feild(
//                                   hint: 'Name',
//                                   controller: member['name'] as TextEditingController,
//                                 ),
//                                 Family_members_Builder_Feild(
//                                   hint: 'DOB',
//                                   controller: member['dob'] as TextEditingController,
//                                 ),
//                                 Family_members_Builder_Feild(
//                                   hint: 'Community Date',
//                                   controller: member['communityDate'] as TextEditingController,
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               children: [
//                                 Family_members_Builder_Feild(
//                                   hint: 'Baptism Date',
//                                   controller: member['baptismDate'],
//                                 ),
//                                 Spacer(),
//                                 IconButton(onPressed: (){
            
//                                     deleteindex(index);
//                                 }, icon:Icon(Icons.delete))
            
                                
//                               ],
//                             ),
//                           ],
//                         );
//                       },
//                     )
            
            
//                              ],
//                            ),
//                          ),
            
//                          SizedBox(height: 15,),
            
//                          Padding(//c1//clicktext
//                            padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 50),
//                            child: TextButton(
//                             style: ButtonStyle(
//                               overlayColor: WidgetStateProperty.all<Color>(Colors.transparent)
//                             ),
//                             onPressed: (){
                           
//                                 addIndex();
                           
//                            }, child: Text("+ Add Family Member",style: TextStyle(fontSize: 14,color: Colors.blue,fontWeight: FontWeight.bold),)),
//                          ),//c1//clicktext*
            
//                          SizedBox(height: 10,),
            
//                          Row(//c1//title2//clicktext//r3
//                          mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                                    Padding(
//                                      padding: const EdgeInsets.only(right: 20,bottom: 10),
//                                      child: ElevatedButton(//r3//elevated button
//                                       onPressed: (){
//                                           searchKey.currentState?.updateState();
//                                       },
//                                       child: Text("CANCEL",style: TextStyle(color: Colors.blue,fontSize:13,fontWeight: FontWeight.bold),),
//                                      style: ElevatedButton.styleFrom(
//                                       shadowColor: Colors.black,
//                                       backgroundColor: Colors.white,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(5),
//                                         side: BorderSide(
//                                           color: Colors.blue,
//                                           width: 0.5,
//                                         )
//                                       )
//                                      ),
//                                      ),//r3//elevated button
//                                    ),
            
//                                     Padding(
//                                      padding: const EdgeInsets.only(right: 40,bottom: 10),
//                                      child: ElevatedButton(//r3//elevated button 2**
//                                       onPressed: (){
                                        
//               searchKey.currentState?.updateState();
//                                         saveFamilyDataSimple();
//                                       },
//                                       child: Text("SUBMIT",style: TextStyle(color: Colors.white,fontSize:13,fontWeight: FontWeight.bold),),
//                                      style: ElevatedButton.styleFrom(
//                                       shadowColor: Colors.black,
//                                       backgroundColor: Colors.blue,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(5),
//                                         side: BorderSide(
//                                           color: Colors.white,
//                                           width: 0.8,
//                                         )
//                                       )
//                                      ),
//                                      ),//r3//elevated button 2*
//                                    ),
                                 
//                           ],
//                          ),//c1//title2//clicktext//r3
//                   ],
//             ),
//           ),//c1*
          
              
//           ),//body container *

//         ),

//       ),

//     );

//   }

//   Column Add_Method_For_Feild( int index) {
//     return Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   SizedBox(height: 20,),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Family_members_Builder_Feild(hint: 'Name'),
                                      
//                                  Family_members_Builder_Feild(hint: 'DOB'),
                                      
//                                       Family_members_Builder_Feild(hint: 'Comunity date'),

                                      


//                                     ],
//                                   ),
//                                   SizedBox(height: 20,),
                                  
//                                    Row(
//                                      children: [
//                                        Family_members_Builder_Feild(hint: 'Baptism date'),
//                                        Spacer(),

//                                       IconButton(onPressed: (){
//                                         deleteindex(index);
//                                       }, icon:Icon(Icons.delete))
//                                      ],
//                                    ),
//                                 ],
//                               );
//   }

//   SizedBox Family_members_Builder_Feild({required String hint,TextEditingController? controller}) {
//     return SizedBox(
//                                         height: 50,
//                                         width: 300,
//                                         child: TextField(
//                                           controller: controller,
//                                           decoration: InputDecoration(
//                                           hintText: hint,
//                                           focusedBorder:OutlineInputBorder(
                                            
                                            
//                                             borderSide: BorderSide(
//                                               width: 1,
//                                               color: const Color.fromARGB(255, 83, 55, 55)
//                                             )
//                                           ) ,
//                                           enabledBorder: OutlineInputBorder(
                                            
                                            
//                                             borderSide: BorderSide(
//                                               width: 1,
//                                               color: Colors.black
//                                             )
//                                           )
//                                         ),),
//                                       );
//   }

//   Padding row1(String hintText,TextInputType keyboardType,{required TextEditingController controller}) {
//     return Padding(
//                            padding: const EdgeInsets.symmetric(horizontal: 20),
//                            child: SizedBox(
//                             width: 300,
//                             height: 60,
//                              child: TextField(
//                               controller: controller,
//                               keyboardType:TextInputType.text,
//                               decoration: InputDecoration(
//                                hintText: hintText,
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(3),
//                                 ),
//                                 enabledBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(4),
//                                   borderSide: BorderSide(
//                                     color: Colors.black,
//                                     width:0.5,
//                                   ),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(4),
//                                   borderSide: BorderSide(
//                                     color: Colors.black,
//                                     width:0.7,
//                                   ),
//                                 )
//                               ),
//                              ),
//                            ),
//                          );
//   }
  
//   void deleteindex(int index) {
//     setState(() {
//       familyControllers.removeAt(index);
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content:Text("Deleted ${index}"))
      
//     );
//   }
// }


class OnWaiting extends StatelessWidget {
  const OnWaiting({super.key});

  @override
  Widget build(BuildContext context) {
    
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;

    return Container(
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
      child: Center(child: Text("Under Progress..........",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),)));
  }
}

