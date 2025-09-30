import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PendingScreen extends StatefulWidget {
  final String doc; // 🔹 Firestore docId (Family No)
  const PendingScreen({super.key, required this.doc});

  @override
  State<PendingScreen> createState() => _PendingScreenState();
}


enum Options
{
  paid,
  unpaid
}

class _PendingScreenState extends State<PendingScreen> {
  final firestore = FirebaseFirestore.instance;
  Map<String, dynamic>? familyData;

  Options? selectedOptions=Options.paid;

  @override
  void initState() {
    super.initState();
    fetchDetails();
  }

  void fetchDetails() async {
    final doc =
        await firestore.collection("church_members").doc(widget.doc).get();

    if (doc.exists) {
      setState(() {
        familyData = doc.data() as Map<String, dynamic>;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Container(
            width: size.width,
            height: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFFCFCFC),
              image: const DecorationImage(
                opacity: 0.5,
                image: AssetImage('assets/images/church.png'),
                fit: BoxFit.none,
                alignment: Alignment.topCenter,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 52, horizontal: 42),
              child: Container(
                width: 1022,
                color: const Color(0xFFF9F9F9),
                child: familyData == null
                    ? const Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ✅ Header row (family no + buttons)
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 43, left: 31, right: 46),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final isMobile =
                                      constraints.maxWidth < 600; // breakpoint
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            width: 2,
                                            height: 19,
                                            color: const Color(0xFF2DB4EB),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            widget.doc, // family no
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 20),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      isMobile
                                          ? Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: _buildButtons(),
                                            )
                                          : Wrap(
                                              spacing: 10,
                                              runSpacing: 10,
                                              children: _buildButtons(),
                                            ),
                                    ],
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 21),

                            // ---------------- Family Details ----------------
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 31),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 75,
                                    runSpacing: 15,
                                    children: [
                                      _infoBlock("Family Head Name:",
                                          familyData?["familyhead"] ?? ""),
                                      _infoBlock("Contact Number:",
                                          familyData?["contact_no"] ?? ""),
                                      _infoBlock("Date of joining:",
                                          familyData?["date_of_joining"] ?? ""),
                                      _infoBlock("Date of Birth:",
                                          familyData?["date_of_birth"] ?? ""),
                                    ],
                                  ),
                                  const SizedBox(height: 25),
                                  Wrap(
                                    spacing: 75,
                                    runSpacing: 15,
                                    children: [
                                      _infoBlock("Communion date:",
                                          familyData?["community_date"] ?? ""),
                                      _infoBlock("Baptism date:",
                                          familyData?["baptism_date"] ?? ""),
                                      _infoBlock("Marriage date:",
                                          familyData?["marriage_date"] ?? ""),
                                    ],
                                  ),
                                  const SizedBox(height: 15),
                                  const Divider(
                                      thickness: 1, color: Color(0xFFDDDDDD)),
                                  const SizedBox(height: 15),
                                  Wrap(
                                    spacing: 75,
                                    runSpacing: 15,
                                    children: [
                                      _infoBlock("Spouse name:",
                                          familyData?["spouse"] ?? ""),
                                      _infoBlock("Date of Birth:",
                                          familyData?["spouse_dob"] ?? ""),
                                      _infoBlock("Communion date:", familyData?[
                                              "spouse_community_date"] ??
                                          ""),
                                      _infoBlock("Marriage date:",
                                          familyData?["spouse_marriage_date"] ??
                                              ""),
                                    ],
                                  ),
                                  const SizedBox(height: 25),
                                  _infoBlock("Baptism date:",
                                      familyData?["spouse_baptism_date"] ?? ""),
                                  const SizedBox(height: 15),
                                  const Divider(
                                      thickness: 1, color: Color(0xFFDDDDDD)),
                                  const SizedBox(height: 15),

                                  // 🔹 Family Members dynamically
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount:
                                        _countFamilyMembers(familyData ?? {}),
                                    itemBuilder: (_, index) {
                                      final i = index + 1;
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Wrap(
                                            spacing: 75,
                                            runSpacing: 15,
                                            children: [
                                              _infoBlock("Family member $i:",
                                                  familyData?[
                                                          "familymember$i"] ??
                                                      ""),
                                              _infoBlock("Date of Birth:",
                                                  familyData?[
                                                          "familymember${i}_dob"] ??
                                                      ""),
                                              _infoBlock(
                                                  "Communion date:",
                                                  familyData?[
                                                          "familymember${i}_community_date"] ??
                                                      ""),
                                              _infoBlock(
                                                  "Marriage date:",
                                                  familyData?[
                                                          "familymember${i}_marriage_date"] ??
                                                      ""),
                                            ],
                                          ),
                                          const SizedBox(height: 25),
                                          _infoBlock(
                                              "Baptism date:",
                                              familyData?[
                                                      "familymember${i}_baptism_date"] ??
                                                  ""),
                                          const SizedBox(height: 15),
                                          const Divider(
                                              thickness: 1,
                                              color: Color(0xFFDDDDDD)),
                                          const SizedBox(height: 15),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Count how many family members exist
  int _countFamilyMembers(Map<String, dynamic> data) {
    int count = 0;
    while (data.containsKey("familymember${count + 1}")) {
      count++;
    }
    return count;
  }

List<Widget> _buildButtons() {
  return [
    SizedBox(
      width: 145,
      height: 44,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2DB4EB),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
        ),
        onPressed: () {
          final nameController = TextEditingController();
          final dateController = TextEditingController();
          final amountController = TextEditingController();
          Options? selectedOptions = Options.paid;

          showDialog(
            context: context,
            builder: (context) {
              final size = MediaQuery.of(context).size;
              final isMobile = size.width < 600;

              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                content: SizedBox(
                  width: isMobile ? size.width * 0.9 : 690,
                  height: isMobile ? size.height * 0.6 : 440,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
                      child: StatefulBuilder(
                        builder: (context, setStateDialog) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Existing UI (2 fields row for mobile/desktop)
                              isMobile
                                  ? Column(
                                      children: [
                                        SizedBox(
                                          height: 63,
                                          child: TextField(
                                            controller: nameController,
                                            decoration: const InputDecoration(
                                              hintText: 'பாக்கியின் பெயர்',
                                              hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(color: Color(0xFFCACACA)),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(color: Color(0xFFCACACA)),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 15),
                                        SizedBox(
                                          height: 63,
                                          child: TextField(
                                            controller: dateController,
                                            decoration: const InputDecoration(
                                              hintText: 'எடுத்த நாள்',
                                              hintStyle: TextStyle(color: Color(0xFFACACAC)),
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
                                            height: 63,
                                            child: TextField(
                                              controller: nameController,
                                              decoration: const InputDecoration(
                                                hintText: 'பாக்கியின் பெயர்',
                                                hintStyle: TextStyle(color: Color(0xFFACACAC)),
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
                                        const SizedBox(width: 15),
                                        Expanded(
                                          child: SizedBox(
                                            height: 63,
                                            child: TextField(
                                              controller: dateController,
                                              decoration: const InputDecoration(
                                                hintText: 'எடுத்த நாள்',
                                                hintStyle: TextStyle(color: Color(0xFFACACAC)),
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

                              const SizedBox(height: 15),

                              // Single amount field
                              SizedBox(
                                width: 320,
                                height: 63,
                                child: TextField(
                                  controller: amountController,
                                  decoration: const InputDecoration(
                                    hintText: 'எடுத்த தொகை',
                                    hintStyle: TextStyle(color: Color(0xFFACACAC)),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Color(0xFFCACACA)),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Radio buttons (Paid/Unpaid)
                              RadioListTile<Options>(
                                title: const Text("Paid"),
                                value: Options.paid,
                                groupValue: selectedOptions,
                                contentPadding: EdgeInsets.zero,
                                onChanged: (Options? option) {
                                  setStateDialog(() {
                                    selectedOptions = option;
                                  });
                                },
                              ),
                              RadioListTile<Options>(
                                title: const Text("Unpaid"),
                                value: Options.unpaid,
                                groupValue: selectedOptions,
                                contentPadding: EdgeInsets.zero,
                                onChanged: (Options? option) {
                                  setStateDialog(() {
                                    selectedOptions = option;
                                  });
                                },
                              ),

                              const SizedBox(height: 30),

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
                                        // 🔹 Firestore backend
                                        if (nameController.text.isNotEmpty &&
                                            dateController.text.isNotEmpty &&
                                            amountController.text.isNotEmpty &&
                                            selectedOptions != null) {
                                          await FirebaseFirestore.instance
                                              .collection("church_members")
                                              .doc(widget.doc) // family doc
                                              .collection("pendings")
                                              .add({
                                            "pending_name": nameController.text,
                                            "date_taken": dateController.text,
                                            "amount": amountController.text,
                                            "status": selectedOptions == Options.paid ? "Paid" : "Unpaid",
                                            "created_at": FieldValue.serverTimestamp(),
                                          });

                                          Navigator.pop(context);
                                        }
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
                          );
                        },
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
        child: const Text("+ Add pending",
            style: TextStyle(color: Colors.white, fontSize: 13)),
      ),
    ),
    const SizedBox(height: 10), // 🔹 spacing for Column mode
    SizedBox(
      width: 145,
      height: 44,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2DB4EB),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
        ),
        onPressed: () {},
        child: const Text("View pending",
            style: TextStyle(color: Colors.white, fontSize: 13)),
      ),
    ),
    const SizedBox(height: 10),
    SizedBox(
      height: 44,
      width: 44,
      child: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.edit),
      ),
    ),
  ];
}


  Widget _infoBlock(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF000000))),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(fontSize: 13, color: Color(0xFF000000))),
      ],
    );
  }
}
