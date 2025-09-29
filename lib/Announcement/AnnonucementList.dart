import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Annonucementlist extends StatefulWidget {
  const Annonucementlist({super.key});

  @override
  State<Annonucementlist> createState() => _AnnonucementlistState();
}

class _AnnonucementlistState extends State<Annonucementlist> {
  List<String> announcementName = [];
  List<String> announcementDate = [];
  List<String> announcementDesc = [];

  int? selectedIndex;

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    final firestore = FirebaseFirestore.instance;
    final res = await firestore.collection("Announcements").get();

    for (var data in res.docs) {
      announcementName.add(data.data()['Announcement_name']);
      announcementDate.add(data.data()['Date']);
      announcementDesc.add(data.data()['Description']);
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600; // breakpoint for mobile
    final buttonWidth = isMobile ? 120.0 : 200.0;
    final fontSizeHeader = isMobile ? 14.0 : 17.0;
    final fontSizeText = isMobile ? 12.0 : 14.0;
    final tablePadding = isMobile ? 8.0 : 18.0;

    return Scaffold(
      backgroundColor: Colors.white,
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
     
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            children: [
             
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Announcement Details :",
                    style: TextStyle(
                        fontSize: fontSizeHeader, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    width: buttonWidth,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor:  Color(0xFF2DB4EB),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: () {
                        searchKey.currentState?.updaetAnnouncement();
                      },
                      child: Text(
                        "+ Add Announcement",
                        style: TextStyle(fontSize: fontSizeText),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 20 : 40),

              // Responsive layout
              isMobile
                  ? buildCardLayout(fontSizeText)
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minWidth: size.width * 0.9),
                        child:
                            buildTableLayout(tablePadding, fontSizeText, isWeb: true),
                      ),
                    ),
            ],
          ),
        ),
      
      
      ),
    );
  }

  /// Table layout for Web/Desktop
  Widget buildTableLayout(double padding, double fontSize,
      {bool isWeb = false}) {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(2),
        2: FlexColumnWidth(2),
        3: FlexColumnWidth(3),
      },
      border: TableBorder.all(color: Colors.black26, width: 0.3),
      children: [
        // Table header
        TableRow(
          decoration: BoxDecoration(
            color: Colors.lightBlue.withOpacity(0.2),
          ),
          children: [
            tableCell("No", padding, fontSize, isHeader: true, isWeb: isWeb),
            tableCell("Announcement Name", padding, fontSize,
                isHeader: true, isWeb: isWeb),
            tableCell("Announcement Date", padding, fontSize,
                isHeader: true, isWeb: isWeb),
            tableCell("Announcement Description", padding, fontSize,
                isHeader: true, isWeb: isWeb),
          ],
        ),
        // Table rows
        for (int i = 0; i < announcementName.length; i++)
          TableRow(
            children: [
              tableCell((i + 1).toString(), padding, fontSize, isWeb: isWeb),
              tableCell(announcementName[i], padding, fontSize, isWeb: isWeb),
              tableCell(announcementDate[i], padding, fontSize, isWeb: isWeb),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = (selectedIndex == i) ? null : i;
                        });
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "View Description",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: fontSize),
                          ),
                          Icon(
                            selectedIndex == i
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                            color: Colors.blue,
                          ),
                        ],
                      ),
                    ),
                    if (selectedIndex == i)
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black26),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          announcementDesc[i],
                          style: TextStyle(fontSize: fontSize - 1),
                          textAlign: TextAlign.left,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }

  /// Card layout for Mobile
  Widget buildCardLayout(double fontSize) {
    return Column(
      children: [
        for (int i = 0; i < announcementName.length; i++)
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("No: ${i + 1}",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: fontSize)),
                  SizedBox(height: 6),
                  Text("Name: ${announcementName[i]}",
                      style: TextStyle(fontSize: fontSize)),
                  SizedBox(height: 4),
                  Text("Date: ${announcementDate[i]}",
                      style: TextStyle(fontSize: fontSize)),
                  SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = (selectedIndex == i) ? null : i;
                      });
                    },
                    child: Row(
                      children: [
                        Text("View Description",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: fontSize)),
                        Icon(
                          selectedIndex == i
                              ? Icons.arrow_drop_up
                              : Icons.arrow_drop_down,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ),
                  if (selectedIndex == i)
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black26),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        announcementDesc[i],
                        style: TextStyle(fontSize: fontSize - 1),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget tableCell(String text, double padding, double fontSize,
      {bool isHeader = false, bool isWeb = false}) {
    return Padding(
      padding: EdgeInsets.all(padding),
      child: ConstrainedBox(
        constraints:
            isWeb ? const BoxConstraints(minWidth: 120) : const BoxConstraints(),
        child: Text(
          text,
          textAlign: TextAlign.center,
          overflow: isWeb ? TextOverflow.ellipsis : TextOverflow.visible,
          softWrap: !isWeb,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
