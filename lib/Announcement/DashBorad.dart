import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {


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
      // family_headname.add(doc.data()['familyhead']);
    });
  }
  
 print("Data loaded: ${family_headname.length} members");
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFFFCFCFC),
          image: DecorationImage(
            opacity: 0.5,
            image: AssetImage('assets/images/church.png'),
            fit: BoxFit.none,
            alignment: Alignment.topCenter,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 600;
            final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1100;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 40,
                vertical: 20,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1400),
                  child: Wrap(
                    alignment: WrapAlignment.start,
                    spacing: 25,
                    runSpacing: 25,
                    children: [
                      // Column 1
                      SizedBox(
                        width: 260,
                        child: Column(
                          children: [
                           _buildTile("Total Church\n    Families", familyno.length.toString()),
                            const SizedBox(height: 20),
                            _buildNameTile("Rev. Jebaraj Gnanaswamy", "Pastorate Chairman"),
                            const SizedBox(height: 20),
                            _buildAnnouncemetTile("Announcements", [
                              {"name": "Theru Jebakootam", "date": "01/08/2025"},
                              {"name": "Announcement name", "date": "Date"},
                              {"name": "Announcement name", "date": "Date"},
                            ]),
                          ],
                        ),
                      ),

                      // Column 2
                      SizedBox(
                        width: 260,
                        child: Column(
                          children: [
                            _buildTile("No. of Official\nMembers", "0"),
                            const SizedBox(height: 20),
                            _buildNameTile("Benny Joseph", "Pastorate Cathethis"),
                            const SizedBox(height: 20),
                            _buildAnnouncemetTile("Prayer Request", [
                              {"name": "Prayer for my life\nMr. Johnson", "date": ""},
                              {"name": "Request goes here\nName of the person", "date": ""},
                              {"name": "Request goes here\nName of the person", "date": ""},
                            ]),
                          ],
                        ),
                      ),

                      // Column 3
                      SizedBox(
                        width: 260,
                        child: Column(
                          children: [
                            _buildTile("No. of Pastorate\nChurches", "0"),
                            const SizedBox(height: 20),
                            _buildNameTile("Robinson", "Church Staff"),
                            const SizedBox(height: 20),
                            _buildPrayerPointsTile("Prayer Points", [
                              "Prayer for Indian Youth",
                              "Point 2",
                              "Point 3",
                              "Point 4",
                              "Point 5",
                            ]),
                          ],
                        ),
                      ),

                      // Right side container
                      Container(
                        width: 270,
                        height: 602,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(width: 1, color: const Color(0xFFF3F3F3)),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Recent Offerings",
                                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18)),
                            const SizedBox(height: 37),
                            _buildRecentOfferings(
                                'Church construction', 'Mr. Richard James', '01/08/2025', '10.00 AM'),
                            const SizedBox(height: 18),
                            _buildRecentOfferings(
                                'Name of Offering', 'Name of the Person', 'Date', 'Time'),
                            const SizedBox(height: 18),
                            _buildRecentOfferings(
                                'Name of Offering', 'Name of the Person', 'Date', 'Time'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }


}

  /// 🔹 Web Layout (Wrapped with horizontal scroll to avoid overflow)
  Widget _buildWebLayout() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Column 1
          Column(
            children: [
              _buildTile("Total Church\nFamilies", "250"),
              const SizedBox(height: 46),
              _buildNameTile("Rev. Jebaraj Gnanaswamy", "Pastorate Chairman"),
              const SizedBox(height: 23),
              _buildAnnouncemetTile(
                "Announcements",
                [
                  {"name": "Theru Jebakootam", "date": "01/08/2025"},
                  {"name": "Announcement name", "date": "Date"},
                  {"name": "Announcement name", "date": "Date"},
                ],
              ),
            ],
          ),
          const SizedBox(width: 25),

          // Column 2
          Column(
            children: [
              _buildTile("No. of Official\nMembers", "0"),
              const SizedBox(height: 46),
              _buildNameTile("Benny Joseph", "Pastorate Cathethis"),
              const SizedBox(height: 23),
              _buildAnnouncemetTile(
                "Prayer Request",
                [
                  {"name": "Prayer for my life\nMr. Johnson", "date": ""},
                  {"name": "Request goes here\nName of the person", "date": ""},
                  {"name": "Request goes here\nName of the person", "date": ""},
                ],
              ),
            ],
          ),
          const SizedBox(width: 25),

          // Column 3
          Column(
            children: [
              _buildTile("No. of Pastorate\nChurches", "10"),
              const SizedBox(height: 46),
              _buildNameTile("Robinson", "Church Staff"),
              const SizedBox(height: 23),
              _buildPrayerPointsTile(
                "Prayer Points",
                [
                  "Prayer for Indian Youth",
                  "Point 2",
                  "Point 3",
                  "Point 4",
                  "Point 5",
                ],
              ),
            ],
          ),
          const SizedBox(width: 27),

          // Right side container
          Container(
            width: 270,
            height: 602,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(width: 1, color: const Color(0xFFF3F3F3)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Recent Offerings",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                  ),
                  const SizedBox(height: 37),
                  _buildRecentOfferings(
                      'Church construction', 'Mr. Richard James',
                      '01/08/2025', '10.00 AM'),
                  const SizedBox(height: 18),
                  _buildRecentOfferings(
                      'Name of Offering', 'Name of the Person', 'Date', 'Time'),
                  const SizedBox(height: 18),
                  _buildRecentOfferings(
                      'Name of Offering', 'Name of the Person', 'Date', 'Time'),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 🔹 Mobile Layout (stacked vertically)
  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Column 1
        _buildTile("Total Church\nFamilies", "250"),
        const SizedBox(height: 20),
        _buildNameTile("Rev. Jebaraj Gnanaswamy", "Pastorate Chairman"),
        const SizedBox(height: 20),
        _buildAnnouncemetTile(
          "Announcements",
          [
            {"name": "Theru Jebakootam", "date": "01/08/2025"},
            {"name": "Announcement name", "date": "Date"},
            {"name": "Announcement name", "date": "Date"},
          ],
        ),
        const SizedBox(height: 30),

        // Column 2
        _buildTile("No. of Official\nMembers", "10"),
        const SizedBox(height: 20),
        _buildNameTile("Benny Joseph", "Pastorate Cathethis"),
        const SizedBox(height: 20),
        _buildAnnouncemetTile(
          "Prayer Request",
          [
            {"name": "Prayer for my life\nMr. Johnson", "date": ""},
            {"name": "Request goes here\nName of the person", "date": ""},
            {"name": "Request goes here\nName of the person", "date": ""},
          ],
        ),
        const SizedBox(height: 30),

        // Column 3
        _buildTile("No. of Pastorate\nChurches", "10"),
        const SizedBox(height: 20),
        _buildNameTile("Robinson", "Church Staff"),
        const SizedBox(height: 20),
        _buildPrayerPointsTile(
          "Prayer Points",
          [
            "Prayer for Indian Youth",
            "Point 2",
            "Point 3",
            "Point 4",
            "Point 5",
          ],
        ),
        const SizedBox(height: 30),

        // Right side container
        Container(
          width: 270,
          height: 602,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(width: 1, color: const Color(0xFFF3F3F3)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Recent Offerings",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                ),
                const SizedBox(height: 37),
                _buildRecentOfferings('Church construction', 'Mr. Richard James',
                    '01/08/2025', '10.00 AM'),
                const SizedBox(height: 18),
                _buildRecentOfferings(
                    'Name of Offering', 'Name of the Person', 'Date', 'Time'),
                const SizedBox(height: 18),
                _buildRecentOfferings(
                    'Name of Offering', 'Name of the Person', 'Date', 'Time'),
              ],
            ),
          ),
        )
      ],
    );
  }

  /// 🔹 Recent Offerings Box
  Container _buildRecentOfferings(
      String Name, String Person, date, String Time) {
    return Container(
      width: 256,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(width: 1, color: const Color(0xFFCFCFCF)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(Name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 14)),
                Text(Time,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 12))
              ],
            ),
            const SizedBox(height: 11),
            Text(Person,
                style: const TextStyle(
                    fontWeight: FontWeight.w500, fontSize: 14)),
            const SizedBox(height: 11),
            Text(date,
                style: const TextStyle(
                    fontWeight: FontWeight.w500, fontSize: 14))
          ],
        ),
      ),
    );
  }


/// 🔹 Small Box (default announcements/offers)
Widget smallBox(String name, String date) {
  return Container(
    width: 251,
    height: 66,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5),
      border: Border.all(width: 1, color: const Color(0xFFCFCFCF)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name),
          if (date.isNotEmpty) Text(date),
        ],
      ),
    ),
  );
}

/// 🔹 Small Prayer Point Box (246 × 42)
Widget prayerPointBox(String text) {
  return Container(
    width: 246,
    height: 42,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5),
      border: Border.all(width: 1, color: Color(0xFFCFCFCF)),
    ),
    alignment: Alignment.centerLeft,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
    ),
  );
}

/// 🔹 Announcement/Prayer/Offerings Tile
Widget _buildAnnouncemetTile(String title, List<Map<String, String>> items) {
  return Container(
    width: 260,
    height: 335,
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(width: 1, color: Color(0xFFF3F3F3))),
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(26.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
          ),
        ),
        ...items.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: smallBox(e["name"]!, e["date"] ?? ""),
            )),
      ],
    ),
  );
}

/// 🔹 Prayer Points Tile
Widget _buildPrayerPointsTile(String title, List<String> points) {
  return Container(
    width: 260,
    height: 335,
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(width: 1, color: Color(0xFFF3F3F3))),
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(26.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
          ),
        ),
        ...points.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: prayerPointBox(p),
            )),
      ],
    ),
  );
}

/// 🔹 Stat Tile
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
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
          const Spacer(),
          Container(width: 1, height: 31, color: Color(0xFFC4C4C4)),
          const Spacer(),
          const SizedBox(width: 12),
          Text(val,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  );
}

/// 🔹 Name Tile
Widget _buildNameTile(String title, String? val) {
  return Container(
    width: 260,
    height: 107,
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(width: 1, color: Color(0xFFF3F3F3))),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 17, fontWeight: FontWeight.w400)),
          Text(val ?? '',
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w400)),
        ],
      ),
    ),
  );
}



  
  // int memberCount = 0;
  // List<String> AnnouncementName = [];
  // List<String> AnnouncementDate = [];
  // List<String> AnnouncementDesc = [];

  // List<String> familyno = [];
  // @override
  // void initState() {
  //   super.initState();
  //   getdata();
  // }

  // getdata() async {
  //   final firestore = FirebaseFirestore.instance;

  //   final alldoc = await firestore.collection('church_members').get();
  //   for (var doc in alldoc.docs) {
  //     setState(() {
  //       familyno.add(doc.id);
  //     });
  //   }
  //   final res = await firestore.collection("Announcements").get();

  //   for (var data in res.docs) {
  //     AnnouncementName.add(data.data()['Announcement_name']);
  //     AnnouncementDate.add(data.data()['Date']);
  //     AnnouncementDesc.add(data.data()['Description']);
  //   }

  //   setState(() {});
  // }

  // Widget innerbox(String title, String? count,
  //     {bool isshow = false, bool showContainer = false, bool spacerr = false}) {
  //   return Container(
  //     width: 250,
  //     alignment: Alignment.center,
  //     height: 100,
  //     decoration: BoxDecoration(
  //       color: Colors.white.withOpacity(0.3),
  //       border: Border.all(color: const Color(0xFF2EB4EB), width: 1),
  //       borderRadius: BorderRadius.circular(4),
  //     ),
  //     child: Padding(
  //       padding: const EdgeInsets.symmetric(horizontal: 20),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceAround,
  //         children: [
  //           Expanded(
  //             child: Text(title,
  //                 textAlign: TextAlign.center,
  //                 style: const TextStyle(
  //                     fontSize: 13, fontWeight: FontWeight.bold)),
  //           ),
  //           spacerr ? const Spacer() : const SizedBox(),
  //           showContainer
  //               ? Container(
  //                   height: 35,
  //                   width: 1,
  //                   color: Colors.black.withOpacity(0.6),
  //                 )
  //               : const SizedBox(),
  //           spacerr ? const Spacer() : const SizedBox(),
  //           if (isshow)
  //             Text(count ?? "",
  //                 textAlign: TextAlign.center,
  //                 style: const TextStyle(
  //                     fontSize: 20, fontWeight: FontWeight.bold)),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Widget longinnerbox(String name, String time, String name2, String date) {
  //   return Container(
  //     width: 250,
  //     height: 100,
  //     decoration: BoxDecoration(
  //         border: Border.all(width: 0.5, color: Colors.black),
  //         borderRadius: BorderRadius.circular(5),
  //         color: Colors.white.withOpacity(0.7)),
  //     padding: const EdgeInsets.all(10),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text(name,
  //                 style: const TextStyle(
  //                     fontSize: 14, fontWeight: FontWeight.bold)),
  //             Text(time,
  //                 style: const TextStyle(
  //                     fontSize: 10, fontWeight: FontWeight.bold)),
  //           ],
  //         ),
  //         Text(name2,
  //             style:
  //                 const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
  //         const SizedBox(height: 5),
  //         Text(date,
  //             style:
  //                 const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
  //       ],
  //     ),
  //   );
  // }

  // Widget longinnerbox2(String name, String date, {bool isshow = false}) {
  //   return Container(
  //     margin: const EdgeInsets.all(8),
  //     width: 250,
  //     decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(5),
  //         border: Border.all(width: 1, color: Colors.black),
  //         color: Colors.white.withOpacity(0.7)),
  //     padding: const EdgeInsets.all(10),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           children: [
  //             isshow ? const Text("A.name :") : const SizedBox(),
  //             Flexible(
  //               child: Text(name,
  //                   style: const TextStyle(
  //                       fontSize: 14, fontWeight: FontWeight.bold)),
  //             ),
  //           ],
  //         ),
  //         const SizedBox(height: 5),
  //         Row(
  //           children: [
  //             isshow ? const Text("A.Date  :") : const SizedBox(),
  //             Text(date,
  //                 style: const TextStyle(
  //                     fontSize: 14, fontWeight: FontWeight.bold)),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget longinnerbox3(String name) {
  //   return Container(
  //     width: 250,
  //     height: 50,
  //     margin: const EdgeInsets.symmetric(horizontal: 8),
  //     decoration: BoxDecoration(
  //         border: Border.all(color: Colors.black),
  //         borderRadius: const BorderRadius.all(Radius.circular(5)),
  //         color: Colors.white.withOpacity(0.7)),
  //     padding: const EdgeInsets.all(10),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       children: [
  //         Flexible(
  //           child: Text(name,
  //               style:
  //                   const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // @override
  // Widget build(BuildContext context) {
  //   return LayoutBuilder(builder: (context, constraints) {
  //     bool isMobile = constraints.maxWidth < 800;

  //     return SingleChildScrollView(
  //       child: Padding(
  //         padding: EdgeInsets.symmetric(
  //             vertical: 20, horizontal: isMobile ? 20 : 60),
  //         child: isMobile
  //             ? Column(
  //                 crossAxisAlignment: CrossAxisAlignment.center,
  //                 children: [
  //                   buildColumn1(),
  //                   const SizedBox(height: 30),
  //                   buildColumn2(),
  //                   const SizedBox(height: 30),
  //                   buildColumn3(),
  //                   const SizedBox(height: 30),
  //                   buildColumn4(),
  //                 ],
  //               )
  //             : Wrap(
  //                 spacing: 30,
  //                 runSpacing: 30,
  //                 alignment: WrapAlignment.start,
  //                 children: [
  //                   buildColumn1(),
  //                   buildColumn2(),
  //                   buildColumn3(),
  //                   buildColumn4(),
  //                 ],
  //               ),
  //       ),
  //     );
  //   });
  // }

  // Widget buildColumn1() {
  //   return Column(
  //     children: [
  //       innerbox("Total Church Member", familyno.length.toString(),
  //           isshow: true, showContainer: true, spacerr: true),
  //       const SizedBox(height: 20),
  //       innerbox("Rev. jebaraj Gnanaswamy \n Pastorate Chairman", "",
  //           isshow: true),
  //       const SizedBox(height: 20),
  //       buildRecentOfferings2("Announcements"),
  //     ],
  //   );
  // }

  // Widget buildColumn2() {
  //   return Column(
  //     children: [
  //       innerbox("Number of  \nOfficial Members", "0",
  //           isshow: true, showContainer: true, spacerr: true),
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
  //       innerbox("Number of \nPastorate", "0",
  //           isshow: true, showContainer: true, spacerr: true),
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
  //       color: Colors.white.withOpacity(0.3),
  //       border: Border.all(color: const Color(0xFF2EB4EB), width: 1),
  //       borderRadius: BorderRadius.circular(4),
  //     ),
  //     child: Padding(
  //       padding: const EdgeInsets.all(8.0),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           const Padding(
  //             padding: EdgeInsets.only(top: 10, left: 5),
  //             child: Text("Recent Offerings",
  //                 style: TextStyle(fontWeight: FontWeight.bold)),
  //           ),
  //           const SizedBox(height: 20),
  //           longinnerbox("Offering 6", "10:00 AM", "John", "01/01/2025"),
  //           const SizedBox(height: 15),
  //           longinnerbox("Offering 2", "11:00 AM", "David", "02/01/2025"),
  //           const SizedBox(height: 12),
  //           longinnerbox("Offering 2", "11:00 AM", "David", "02/01/2025"),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Widget buildRecentOfferings2(String title) {
  //   return Container(
  //     width: 250,
  //     height: 380,
  //     decoration: BoxDecoration(
  //       color: Colors.white.withOpacity(0.3),
  //       border: Border.all(color: const Color(0xFF2EB4EB), width: 1),
  //       borderRadius: BorderRadius.circular(4),
  //     ),
  //     child: SingleChildScrollView(
  //       child: Column(
  //         children: [
  //           Padding(
  //             padding: const EdgeInsets.all(23),
  //             child: Text(title,
  //                 style: const TextStyle(fontWeight: FontWeight.bold)),
  //           ),
  //           const SizedBox(height: 18),
  //           for (int i = 0; i < AnnouncementName.length; i++)
  //             longinnerbox2(AnnouncementName[i], AnnouncementDate[i],
  //                 isshow: true)
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Widget buildRecentOfferings3(String title) {
  //   return Container(
  //     width: 250,
  //     height: 380,
  //     decoration: BoxDecoration(
  //       color: Colors.white.withOpacity(0.3),
  //       border: Border.all(color: const Color(0xFF2EB4EB), width: 1),
  //       borderRadius: BorderRadius.circular(4),
  //     ),
  //     child: Column(
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.all(23),
  //           child: Text(title,
  //               style: const TextStyle(fontWeight: FontWeight.bold)),
  //         ),
  //         const SizedBox(height: 18),
  //         longinnerbox2("Prayer for my life", "Mr.johnson"),
  //         const SizedBox(height: 15),
  //         longinnerbox2("Request goes here", "Name of the Person"),
  //         const SizedBox(height: 15),
  //         longinnerbox2("Request goes here", "Name of the person"),
  //         const SizedBox(height: 12),
  //       ],
  //     ),
  //   );
  // }

  // Widget buildRecentOfferings4(String title) {
  //   return Container(
  //     width: 250,
  //     height: 380,
  //     decoration: BoxDecoration(
  //       color: Colors.white.withOpacity(0.3),
  //       border: Border.all(color: const Color(0xFF2EB4EB), width: 1),
  //       borderRadius: BorderRadius.circular(4),
  //     ),
  //     child: Column(
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.symmetric(vertical: 10),
  //           child: Text(title,
  //               style: const TextStyle(fontWeight: FontWeight.bold)),
  //         ),
  //         const SizedBox(height: 18),
  //         longinnerbox3("Prayer for indian Youth"),
  //         const SizedBox(height: 12),
  //         longinnerbox3("point 2"),
  //         const SizedBox(height: 12),
  //         longinnerbox3("point 3"),
  //         const SizedBox(height: 12),
  //         longinnerbox3("point 4"),
  //         const SizedBox(height: 12),
  //         longinnerbox3("point 5"),
  //       ],
  //     ),
  //   );
  // }




