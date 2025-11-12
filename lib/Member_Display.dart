import 'dart:collection';
import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChurchMember extends StatefulWidget {
  ChurchMember({super.key});

  @override
  State<ChurchMember> createState() => _ChurchMemberState();
}

class _ChurchMemberState extends State<ChurchMember> {
  List<String> familyno = [];
  List<String> family_headname = [];
  final firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    
    fetchFromDb();
  }

  void fetchFromDb() async {
    print("Fetching data...");
    final alldoc = await firestore.collection('church_members').get();

    if (!mounted) return;

  for (var doc in alldoc.docs) {
    setState(() {
      familyno.add(doc.id);
      final head = doc.data()['familyhead'];
      family_headname.add(head ?? "Unknown");
    });
  }


    print("Data loaded: ${family_headname.length} members");
  }

  void _showEditDialog(
    BuildContext context,
    int index,
    String familyNo,
    String headName,
  ) {
    final familyNoController = TextEditingController(text: familyNo);
    final headNameController = TextEditingController(text: headName);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Member"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                    controller: familyNoController,
                    decoration: InputDecoration(labelText: "Family No.")),
                TextField(
                    controller: headNameController,
                    decoration:
                        InputDecoration(labelText: "Family Head Name")),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                firestore
                    .collection("church_members")
                    .doc(familyNo)
                    .update({
                  "familyhead": headNameController.text,
                });

                setState(() {
                  familyno[index] = familyNoController.text;
                  family_headname[index] = headNameController.text;
                });

                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;

    final isMobile = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;
    final isDesktop = screenWidth >= 1200;

    // Helper functions for responsive sizes
    double getFontSize(double mobile, double tablet, double desktop) {
      if (isMobile) return mobile;
      if (isTablet) return tablet;
      return desktop;
    }

    double getContainerWidth(double mobile, double tablet, double desktop) {
      if (isMobile) return mobile;
      if (isTablet) return tablet;
      return desktop;
    }

    double getContainerHeight(double mobile, double tablet, double desktop) {
      if (isMobile) return mobile;
      if (isTablet) return tablet;
      return desktop;
    }

    double getSpacing(double mobile, double tablet, double desktop) {
      if (isMobile) return mobile;
      if (isTablet) return tablet;
      return desktop;
    }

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
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: getSpacing(
                    size.width * 0.05, size.width * 0.03, size.width * 0.02),
                vertical: 38,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: getSpacing(10, 15, 20)),

                  // Total Families Container
                  isMobile
                      ? Flexible(
                          flex: 2,
                          child:_buildTile("Total Church\n    Families",
                          familyno.length.toString()),

                          // Container(
                          //   height: getContainerHeight(
                          //       size.height / 12, size.height / 10, size.height / 9),
                          //   decoration: BoxDecoration(
                          //     color: Colors.lightBlue.withOpacity(0.04),
                          //     borderRadius: BorderRadius.circular(5),
                          //     border: Border.all(color: Colors.lightBlue, width: 1),
                          //   ),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //     children: [
                          //       SizedBox(width: 10),
                          //       Text(
                          //         "\tTotal Chuch\n\t\t\tFamilies",
                          //         style: TextStyle(
                          //           fontSize: getFontSize(12, 14, 16),
                          //           fontWeight: FontWeight.w300,
                          //         ),
                          //       ),
                          //       SizedBox(width: 10),
                          //       Container(
                          //         height: 25,
                          //         width: 1,
                          //         color: Colors.black.withOpacity(0.6),
                          //       ),
                          //       SizedBox(width: 10),
                          //       Text(
                          //         family_headname.length.toString(),
                          //         style: TextStyle(
                          //           fontSize: getFontSize(16, 18, 20),
                          //           fontWeight: FontWeight.w100,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        )
                      : _buildTile("Total Church\n    Families",
                          family_headname.length.toString()),
                  isMobile ? SizedBox() : Spacer(),
                  SizedBox(width: getSpacing(10, 20, 30)),

                  // Add Members Button
                  isMobile
                      ? SizedBox() 
                      : SizedBox(
                          height: getContainerHeight(40, 45, 50),
                          width: getContainerWidth(140, 160, 180),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Color(0xFF2DB4EB),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            onPressed: () {
                              searchKey.currentState?.updateState();
                            },
                            child: Text(
                              "+ Add Members",
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                ],
              ),
            ),
            SizedBox(height: getSpacing(10, 15, 20)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(getSpacing(8, 10, 12)),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Table(
                    border: TableBorder(
                      horizontalInside: BorderSide.none,
                      verticalInside: BorderSide.none,
                    ),
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(2),
                      3: FlexColumnWidth(2),
                      4: FlexColumnWidth(2),
                      5: FlexColumnWidth(1),
                    },
                    children: [
                      TableRow(
                        decoration: BoxDecoration(
                            color: Colors.lightBlue.withOpacity(0.2)),
                        children: [
                          tableCell("Family No.", getFontSize(12, 14, 16)),
                          tableCell("Family Head Name", getFontSize(12, 14, 16)),
                          tableCell("Edit", getFontSize(12, 14, 16)),
                        ],
                      ),
                      for (int i = 0; i < familyno.length; i++)
                    TableRow(
                      decoration: BoxDecoration(color: Colors.white),
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            searchKey.currentState?.updateToPendingState(familyno[i]);
                          },
                          child: tableCell(familyno[i], getFontSize(12, 14, 16)),
                        ),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                             searchKey.currentState?.updateToPendingState(familyno[i]);
                          },
                          child: tableCell(family_headname[i], getFontSize(12, 14, 16)),
                        ),
                        Padding(
                          padding: EdgeInsets.all(getSpacing(8, 10, 12)),
                          child: IconButton(
                            disabledColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            visualDensity: VisualDensity(horizontal: 0, vertical: 0),
                            splashColor: Colors.transparent,
                            icon: Icon(
                              Icons.edit,
                              color: Colors.blue,
                              size: getFontSize(18, 20, 22),
                            ),
                            onPressed: () {
                             searchKey.currentState ?.updateShowedit(familyno[i]);
                            },
                          ),
                        ),
                      ],
                    ),

                
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: isMobile
          ? FloatingActionButton(
            shape: CircleBorder(),
              backgroundColor: Color(0xFF2DB4EB),
              onPressed: () {
                searchKey.currentState?.updateState();
              },
              child: Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildTile(String title, String val) {
    return Container(
      width: 260,
      height: 90,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(width: 1, color: Color(0xFFF3F3F3))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            const Spacer(),
            Container(width: 1, height: 31, color: Color(0xFFC4C4C4)),
            const Spacer(),
            const SizedBox(width: 12),
            Text(val,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget tableCell(String text, double fontSize) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: fontSize),
      ),
    );
  }
}
