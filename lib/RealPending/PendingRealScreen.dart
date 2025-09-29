import 'package:flutter/material.dart';

class PendingTablePage extends StatelessWidget {
  PendingTablePage({Key? key}) : super(key: key);

  // Dummy data
  final List<String> dates = ["29-09-2025", "28-09-2025", "27-09-2025"];
  final List<String> pendingNames = ["user1", "user2", "test user3"];
  final List<String> amounts = ["₹500", "₹1200", "₹300"];
  final List<String> paidCounts = ["50", "50", "10"];
  final List<String> unpaidCounts = ["21", "12", "20"];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      appBar: isMobile ? AppBar(title: const Text("Pending Table")) : null,
      floatingActionButton: isMobile
          ? FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.add),
            )
          : null,
      body: Container(
        width: size.width,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Show Add Common Pending button only on Web/Tablet
            if (!isMobile)
              Padding(
                padding: const EdgeInsets.only(top: 40, right: 50),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 220,
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: const Color(0xFF2DB4EB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "+ Add Common Pending",
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            SizedBox(height: getSpacing(10, 15, 20)),
            Padding(
              padding: const EdgeInsets.only(top: 130, left: 20, right: 20),
              child: Table(
                border: TableBorder(
                  horizontalInside: BorderSide.none,
                  verticalInside: BorderSide.none,
                ),
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(3),
                  2: FlexColumnWidth(2),
                  3: FlexColumnWidth(2),
                  4: FlexColumnWidth(2),
                  5: FlexColumnWidth(1),
                },
                children: [
                  // Table Header
                  TableRow(
                    decoration:  BoxDecoration(color: Colors.blue.withOpacity(0.2)
                    )

                    ,
                    children: [
                      tableCell("Date", getFontSize(context, 10, 14, 16),
                          isHeader: true),
                      tableCell("Pending Name",
                          getFontSize(context, 10, 14, 16),
                          isHeader: true),
                      tableCell("Amount", getFontSize(context, 10, 14, 16),
                          isHeader: true),
                      tableCell("Paid Count", getFontSize(context, 10, 14, 16),
                          isHeader: true),
                      tableCell("Unpaid Count",
                          getFontSize(context, 10, 14, 16),
                          isHeader: true),
                      tableCell("", getFontSize(context, 12, 14, 16),
                          isHeader: true),
                    ],
                  ),
                  // Table Rows
                  for (int i = 0; i < dates.length; i++) ...[
                    TableRow(
                      decoration:
                          const BoxDecoration(color: Color(0xFFFAFAFA)),
                      children: [
                        tableCell(dates[i], getFontSize(context, 12, 14, 16)),
                        tableCell(
                            pendingNames[i], getFontSize(context, 12, 14, 16)),
                        tableCell(amounts[i], getFontSize(context, 12, 14, 16)),
                        tableCell(
                            paidCounts[i], getFontSize(context, 12, 14, 16)),
                        tableCell(
                            unpaidCounts[i], getFontSize(context, 12, 14, 16)),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.arrow_forward_ios,
                                size: 16, color: Color(0xFFC8C8C8)),
                          ),
                        ),
                      ],
                    ),
                    // Spacing row
                    const TableRow(
                      children: [
                        SizedBox(height: 8),
                        SizedBox(height: 8),
                        SizedBox(height: 8),
                        SizedBox(height: 8),
                        SizedBox(height: 8),
                        SizedBox(height: 8),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tableCell(String text, double fontSize, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: isHeader ? FontWeight.w400 : FontWeight.w400,
        ),
      ),
    );
  }

  // Dummy spacing and font functions
  double getSpacing(double small, double medium, double large) {
    return 10;
  }

  double getFontSize(BuildContext context, double small, double medium, double large) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return small; // mobile → smaller font
    if (width < 1200) return medium; // tablet
    return large; // web
  }
}
