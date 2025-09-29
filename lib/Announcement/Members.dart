import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:churchproject/search.dart';

class Members extends StatefulWidget {
  Members({super.key});

  @override
  State<Members> createState() => _MembersState();
}

class _MembersState extends State<Members> {
  final family_n0 = TextEditingController();
  final family_head = TextEditingController();
  final contact_no = TextEditingController();
  final date_of_birth = TextEditingController();
  final date_of_joining = TextEditingController();
  final baptism_date = TextEditingController();
  final community_date = TextEditingController();
  final marriage_date = TextEditingController();

  // spouse
  final name = TextEditingController();
  final date_of_birth2 = TextEditingController();
  final community_date2 = TextEditingController();
  final baptism_date2 = TextEditingController();
  final marriage_date2 = TextEditingController();

  List<Map<String, TextEditingController>> familyControllers = [];

  final firestore = FirebaseFirestore.instance;

void saveFamilyDataSimple() async {
  try {
    Map<String, dynamic> familyData = {
      // Family head flat fields
      "familyhead": family_head.text.trim(),
      "contact_no": contact_no.text.trim(),
      "date_of_birth": date_of_birth.text.trim(),
      "date_of_joining": date_of_joining.text.trim(),
      "baptism_date": baptism_date.text.trim(),
      "community_date": community_date.text.trim(),
      "marriage_date": marriage_date.text.trim(),

      // Spouse flat fields
      "spouse": name.text.trim(),
      "spouse_dob": date_of_birth2.text.trim(),
      "spouse_community_date": community_date2.text.trim(),
      "spouse_baptism_date": baptism_date2.text.trim(),
      "spouse_marriage_date": marriage_date2.text.trim(),
    };

    // Family members as flat fields
    for (int i = 0; i < familyControllers.length; i++) {
      final member = familyControllers[i];
      familyData["familymember${i + 1}"] =
          member['name']?.text.trim() ?? '';
      familyData["familymember${i + 1}_dob"] =
          member['dob']?.text.trim() ?? '';
      familyData["familymember${i + 1}_community_date"] =
          member['communityDate']?.text.trim() ?? '';
      familyData["familymember${i + 1}_baptism_date"] =
          member['baptismDate']?.text.trim() ?? '';
    }

  await firestore
      .collection("church_members")
      .doc(family_n0.text)
      .set(familyData);

    print("Family data saved successfully!");
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Family data saved successfully!")),
    );
  } catch (e) {
    print("Error saving family data: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error saving data: $e")),
    );
  }
}

  void addIndex() {
    setState(() {
      familyControllers.add({
        'name': TextEditingController(),
        'dob': TextEditingController(),
        'communityDate': TextEditingController(),
        'baptismDate': TextEditingController(),
      });
    });
  }

  void deleteindex(int index) {
    setState(() {
      familyControllers.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Deleted member ${index + 1}")),
    );
  }

  @override
  Widget build(BuildContext context) {
   final size = MediaQuery.of(context).size;
  final isMobile = size.width < 600; //

    return Scaffold(
      backgroundColor: Color(0xFFFCFCFC),
      body: SingleChildScrollView(
        child: Padding(
           padding: EdgeInsets.only(
          top: 40,
          left: isMobile ? 20 : 82,  // reduced left padding on mobile
          right: isMobile ? 20 : size.width * 0.07, 
        ),
          child: Container(
            width: size.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/church.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 52, horizontal: 42),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionTitle("Family Head Details:"),
                    SizedBox(height: 17),

                    /// Family Head
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        rowField("Family Number", controller: family_n0),
                        rowField("Family Head Name", controller: family_head),
                        rowField("Contact Number",
                            controller: contact_no,
                            keyboardType: TextInputType.number),
                      ],
                    ),
                    SizedBox(height: 20),

                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        rowField("Date of Joining",
                            controller: date_of_joining),
                        rowField("Date of Birth", controller: date_of_birth),
                        rowField("Baptism Date", controller: baptism_date),
                      ],
                    ),
                    SizedBox(height: 20),

                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        rowField("Communion Date",
                            controller: community_date),
                        rowField("Marriage Date",
                            controller: marriage_date),
                      ],
                    ),

                    SizedBox(height: 25),
                    sectionTitle("Spouse Details:"),
                    SizedBox(height: 17),

                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        rowField("Name", controller: name),
                        rowField("Date of Birth",
                            controller: date_of_birth2),
                        rowField("Communion Date",
                            controller: community_date2),
                      ],
                    ),
                    SizedBox(height: 20),

                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        rowField("Baptism Date",
                            controller: baptism_date2),
                        rowField("Marriage Date",
                            controller: marriage_date2),
                      ],
                    ),

                    /// Family Members
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: familyControllers.length,
                      separatorBuilder: (_, __) => SizedBox(height: 20),
                      itemBuilder: (_, index) {
                        final member = familyControllers[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 25),
                            sectionTitle("Family Member ${index + 1}:"),
                            SizedBox(height: 10),
                            Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: [
                                rowField("Name", controller: member['name']!),
                                rowField("Date Of Birth",
                                    controller: member['dob']!),
                                rowField("Community Date",
                                    controller: member['communityDate']!),
                              ],
                            ),
                            SizedBox(height: 20),
                            Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: [
                                rowField("Baptism Date",
                                    controller: member['baptismDate']!),
                                IconButton(
                                  onPressed: () => deleteindex(index),
                                  icon: Icon(Icons.delete, color: Colors.red),
                                ),
                              ],
                            )
                          ],
                        );
                      },
                    ),

                    SizedBox(height: 25),
                    TextButton(
                      style: ButtonStyle(
                        elevation: WidgetStateProperty.all(0),
                        backgroundColor:
                            WidgetStateProperty.all(Colors.transparent),
                        shadowColor:
                            WidgetStateProperty.all(Colors.transparent),
                        overlayColor:
                            WidgetStateProperty.all(Colors.transparent),
                      ),
                      onPressed: addIndex,
                      child: Text("+ Add Family Member",
                          style: TextStyle(
                              color: Color(0xFF2DB4EB),
                              fontSize: 14,
                              fontWeight: FontWeight.w400)),
                    ),
                    SizedBox(height: 20),
                     isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            cancelButton(),
                            SizedBox(height: 10),
                            submitButton(),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            cancelButton(),
                            SizedBox(width: 10),
                            submitButton(),
                          ],
                        ),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(title,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500));
  }

  Widget rowField(String hint,
      {required TextEditingController controller,
      TextInputType keyboardType = TextInputType.text}) {
    return SizedBox(
      width: 250,
      height: 47,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          enabledBorder:
              OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFCACACA))),
          focusedBorder:
              OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFCACACA))),
          hintText: hint,
          hintStyle: TextStyle(
              color: Color(0xFFACACAC),
              fontSize: 12,
              fontWeight: FontWeight.w400),
        ),
      ),
    );
  }

  Widget cancelButton() {
    return SizedBox(
      width: 117,
      height: 44,
      child: ElevatedButton(
        onPressed: () => searchKey.currentState?.updateState(),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          splashFactory: NoSplash.splashFactory,
          backgroundColor: Colors.white,
          shadowColor: Colors.transparent,
          side: BorderSide(color: Color(0xFF2DB4EB)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: Text(
          "CANCEL",
          style: TextStyle(
            color: Color(0xFF2DB4EB),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget submitButton() {
    return SizedBox(
      width: 117,
      height: 44,
      child: ElevatedButton(
        onPressed: () {
          searchKey.currentState?.updateState();
          saveFamilyDataSimple();
        },
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          backgroundColor: Color(0xFF2DB4EB)

        ),
        child: Text(
          "SUBMIT",
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}


// Widget responsiveRow(List<Widget> children) {
//   return LayoutBuilder(
//     builder: (context, constraints) {
//       final isWeb = constraints.maxWidth > 900;

//       if (isWeb) {
//         return Padding(
//           padding: const EdgeInsets.only(left: 50), // ✅ gap from start
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               for (int i = 0; i < children.length; i++) ...[
//                 ConstrainedBox(
//                   constraints: const BoxConstraints(
//                     maxWidth: 280, // width of each textfield
//                   ),
//                   child: children[i],
//                 ),
//                 if (i != children.length - 1)
//                   const SizedBox(width: 100), // ✅ space between fields
//               ]
//             ],
//           ),
//         );
//       } else {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: children.map((e) {
//             return Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8),
//               child: e,
//             );
//           }).toList(),
//         );
//       }
//     },
//   );
// }
