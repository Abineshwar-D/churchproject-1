import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

enum Options { paid, unpaid }

class PendingTablePage extends StatefulWidget {
  const PendingTablePage({Key? key}) : super(key: key);

  @override
  State<PendingTablePage> createState() => _PendingTablePageState();
}

class _PendingTablePageState extends State<PendingTablePage> {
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
              onPressed: () => showAddPendingDialog(context),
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
                              backgroundColor: Color(0xFF2DB4EB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () => showAddPendingDialog(context),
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
                  TableRow(
                    decoration: BoxDecoration(color: Colors.blue.withOpacity(0.2)),
                    children: [
                      tableCell("Date", getFontSize(context, 10, 14, 16), isHeader: true),
                      tableCell("Pending Name", getFontSize(context, 10, 14, 16), isHeader: true),
                      tableCell("Amount", getFontSize(context, 10, 14, 16), isHeader: true),
                      tableCell("Paid Count", getFontSize(context, 10, 14, 16), isHeader: true),
                      tableCell("Unpaid Count", getFontSize(context, 10, 14, 16), isHeader: true),
                      tableCell("", getFontSize(context, 12, 14, 16), isHeader: true),
                    ],
                  ),
                  for (int i = 0; i < dates.length; i++) ...[
                    TableRow(
                      decoration: const BoxDecoration(color: Color(0xFFFAFAFA)),
                      children: [
                        tableCell(dates[i], getFontSize(context, 12, 14, 16)),
                        tableCell(pendingNames[i], getFontSize(context, 12, 14, 16)),
                        tableCell(amounts[i], getFontSize(context, 12, 14, 16)),
                        tableCell(paidCounts[i], getFontSize(context, 12, 14, 16)),
                        tableCell(unpaidCounts[i], getFontSize(context, 12, 14, 16)),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFFC8C8C8)),
                          ),
                        ),
                      ],
                    ),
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

  double getSpacing(double small, double medium, double large) => 10;

  double getFontSize(BuildContext context, double small, double medium, double large) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return small;
    if (width < 1200) return medium;
    return large;
  }

void showAddPendingDialog(BuildContext context) {
  final size = MediaQuery.of(context).size;
  final isMobile = size.width < 600;

  final nameController = TextEditingController();
  final dateController = TextEditingController();
  final amountController = TextEditingController();
  final dueDateController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        content: SizedBox(
          width: isMobile ? size.width * 0.9 : 690,
          height: isMobile ? size.height * 0.75 : 400,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // First row: Name & Date
                  isMobile
                      ? Column(
                          children: [
                            SizedBox(
                              height: 60,
                              child: TextField(
                                controller: nameController,
                                decoration: const InputDecoration(
                                  hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                  hintText: 'பாக்கியின் பெயர்',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 60,
                              child: TextField(
                                controller: dateController,
                                decoration: const InputDecoration(
                                  hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                  hintText: 'நாள்',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 60,
                                child: TextField(
                                  controller: nameController,
                                  decoration: const InputDecoration(
                                    hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                    hintText: 'பாக்கியின் பெயர்',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 60,
                                child: TextField(
                                  controller: dateController,
                                  decoration: const InputDecoration(
                                    hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                    hintText: 'நாள்',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                  const SizedBox(height: 12),

                  // Second row: Amount & Due Date
                  isMobile
                      ? Column(
                          children: [
                            SizedBox(
                              height: 60,
                              child: TextField(
                                controller: amountController,
                                decoration: const InputDecoration(
                                  hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                  hintText: 'பாக்கியின் தொகை',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 60,
                              child: TextField(
                                controller: dueDateController,
                                decoration: const InputDecoration(
                                  hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                  hintText: 'பாக்கி செலுத்த கடைசிநாள்',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFFCACACA)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 60,
                                child: TextField(
                                  controller: amountController,
                                  decoration: const InputDecoration(
                                    hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                    hintText: 'பாக்கியின் தொகை',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 60,
                                child: TextField(
                                  controller: dueDateController,
                                  decoration: const InputDecoration(
                                    hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                    hintText: 'பாக்கி செலுத்த கடைசிநாள்',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                  SizedBox(height: 160),

                  // Buttons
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
                          onPressed: () => Navigator.pop(context),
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
                          onPressed: () async {
                            // Firestore backend
                            if (nameController.text.isNotEmpty &&
                                dateController.text.isNotEmpty &&
                                amountController.text.isNotEmpty &&
                                dueDateController.text.isNotEmpty) {
                              await FirebaseFirestore.instance
                                  .collection("Pendings")
                                  .add({
                                "pending_name": nameController.text,
                                "date_taken": dateController.text,
                                "amount": amountController.text,
                                "due_date": dueDateController.text,
                                "created_at": FieldValue.serverTimestamp(),
                              });

                              Navigator.pop(context); // close dialog
                            }
                          },
                          child: const Text(
                            "Submit",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

}
