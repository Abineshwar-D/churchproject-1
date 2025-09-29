import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateFeild extends StatefulWidget {
  final String i;
  UpdateFeild({super.key, this.i = "0"});

  @override
  State<UpdateFeild> createState() => _UpdateFeildState();
}

class _UpdateFeildState extends State<UpdateFeild> {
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

  @override
  void initState() {
    super.initState();
    fetchDetails();
  }

  /// 🔹 Fetch data from Firestore and fill textfields
  void fetchDetails() async {
    final doc =
        await firestore.collection("church_members").doc(widget.i).get();

    if (!doc.exists) return;
    final data = doc.data() as Map<String, dynamic>;

    print(data);

    // 🔹 Family Head
    family_n0.text = widget.i;
    family_head.text = data['familyhead'] ?? "";
    contact_no.text = data['contact_no'] ?? "";
    date_of_birth.text = data['date_of_birth'] ?? "";
    date_of_joining.text = data['date_of_joining'] ?? "";
    baptism_date.text = data['baptism_date'] ?? "";
    community_date.text = data['community_date'] ?? "";
    marriage_date.text = data['marriage_date'] ?? "";

    // 🔹 Spouse
    name.text = data['spouse'] ?? "";
    date_of_birth2.text = data['spouse_dob'] ?? "";
    community_date2.text = data['spouse_community_date'] ?? "";
    baptism_date2.text = data['spouse_baptism_date'] ?? "";
    marriage_date2.text = data['spouse_marriage_date'] ?? "";

    // 🔹 Clear old members
    familyControllers.clear();

    // 🔹 Add dynamic family members by index
    int index = 1;
    while (data.containsKey("familymember$index")) {
      familyControllers.add({
        'name': TextEditingController(text: data["familymember$index"] ?? ""),
        'dob': TextEditingController(
            text: data["familymember${index}_dob"] ?? ""),
        'communityDate': TextEditingController(
            text: data["familymember${index}_community_date"] ?? ""),
        'baptismDate': TextEditingController(
            text: data["familymember${index}_baptism_date"] ?? ""),
      });
      index++;
    }

    setState(() {});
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
  void dispose() {
    family_n0.dispose();
    family_head.dispose();
    contact_no.dispose();
    date_of_birth.dispose();
    date_of_joining.dispose();
    baptism_date.dispose();
    community_date.dispose();
    marriage_date.dispose();

    name.dispose();
    date_of_birth2.dispose();
    community_date2.dispose();
    baptism_date2.dispose();
    marriage_date2.dispose();

    for (var member in familyControllers) {
      member.values.forEach((controller) => controller.dispose());
    }
    super.dispose();
  }
  Widget responsiveRow(List<Widget> children) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children
                .map((child) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: child,
                    ))
                .toList(),
          );
        } else {
          return Row(children: children);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
       final size = MediaQuery.of(context).size;
  final isMobile = size.width < 600; //

    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
          top: 40,
          left: isMobile ? 20 : 82,  // reduced left padding on mobile
          right: isMobile ? 20 : size.width * 0.07, // reduced right padding
        ),
          child: Container(
            width: size.width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/church.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.white,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 52, horizontal: 42),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionTitle("Family Head Details:"),
                    const SizedBox(height: 17),
                    responsiveRow([
                      rowField("Family Number", controller: family_n0),
                      const SizedBox(width: 20),
                      rowField("Family Head Name", controller: family_head),
                      const SizedBox(width: 20),
                      rowField("Contact Number",
                          controller: contact_no,
                          keyboardType: TextInputType.number),
                    ]),
                    const SizedBox(height: 20),
                    responsiveRow([
                      rowField("Date of Joining",
                          controller: date_of_joining),
                      const SizedBox(width: 20),
                      rowField("Date of Birth", controller: date_of_birth),
                      const SizedBox(width: 20),
                      rowField("Baptism Date", controller: baptism_date),
                    ]),
                    const SizedBox(height: 20),
                    responsiveRow([
                      rowField("Communion Date",
                          controller: community_date),
                      const SizedBox(width: 20),
                      rowField("Marriage Date", controller: marriage_date),
                    ]),
                    const SizedBox(height: 25),
                    sectionTitle("Spouse Details:"),
                    const SizedBox(height: 17),
                    responsiveRow([
                      rowField("Name", controller: name),
                      const SizedBox(width: 20),
                      rowField("Date of Birth", controller: date_of_birth2),
                      const SizedBox(width: 20),
                      rowField("Communion Date", controller: community_date2),
                    ]),
                    const SizedBox(height: 20),
                    responsiveRow([
                      rowField("Baptism Date", controller: baptism_date2),
                      const SizedBox(width: 20),
                      rowField("Marriage Date", controller: marriage_date2),
                    ]),

                    // 🔹 Family members
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: familyControllers.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 20),
                      itemBuilder: (_, index) {
                        final member = familyControllers[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 25),
                            sectionTitle("Family Member ${index + 1}:"),
                            const SizedBox(height: 10),
                            responsiveRow([
                              rowField("Name", controller: member['name']!),
                              const SizedBox(width: 20),
                              rowField("Date Of Birth",
                                  controller: member['dob']!),
                              const SizedBox(width: 20),
                              rowField("Community Date",
                                  controller: member['communityDate']!),
                            ]),
                            const SizedBox(height: 20),
                            responsiveRow([
                              rowField("Baptism Date",
                                  controller: member['baptismDate']!),
                              IconButton(
                                onPressed: () => deleteindex(index),
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                              ),
                            ]),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 25),
                    TextButton(
                      style: ButtonStyle(
                        elevation: MaterialStateProperty.all(0),
                        backgroundColor:
                            MaterialStateProperty.all(Colors.transparent),
                        shadowColor:
                            MaterialStateProperty.all(Colors.transparent),
                        overlayColor:
                            MaterialStateProperty.all(Colors.transparent),
                      ),
                      onPressed: addIndex,
                      child: const Text("+ Add Family Member",
                          style: TextStyle(
                              color: Color(0xFF2DB4EB),
                              fontSize: 14,
                              fontWeight: FontWeight.w400)),
                    ),
                    const SizedBox(height: 20),

                    // Buttons
                      isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            cancelButton(),
                            SizedBox(height: 10),
                            updateButton()
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            cancelButton(),
                            SizedBox(width: 10),
                           updateButton()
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
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500));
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
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFCACACA))),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFCACACA))),
          hintText: hint,
          hintStyle: const TextStyle(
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
        onPressed: () {
          searchKey.currentState?.updateShowedit("0");
        },
        style: ElevatedButton.styleFrom(
          elevation: 0,
          splashFactory: NoSplash.splashFactory,
          backgroundColor: Colors.white,
          shadowColor: Colors.transparent,
          side: const BorderSide(color: Color(0xFF2DB4EB)),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: const Text(
          "CANCEL",
          style: TextStyle(
              color: Color(0xFF2DB4EB),
              fontSize: 14,
              fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  /// 🔹 Update Firestore with all fields
  Widget updateButton() {
    return SizedBox(
      width: 117,
      height: 44,
      child: ElevatedButton(
        onPressed: () async {
          Map<String, dynamic> updateData = {
            "familyhead": family_head.text,
            "contact_no": contact_no.text,
            "date_of_birth": date_of_birth.text,
            "date_of_joining": date_of_joining.text,
            "baptism_date": baptism_date.text,
            "community_date": community_date.text,
            "marriage_date": marriage_date.text,
            "spouse": name.text,
            "spouse_dob": date_of_birth2.text,
            "spouse_community_date": community_date2.text,
            "spouse_baptism_date": baptism_date2.text,
            "spouse_marriage_date": marriage_date2.text,
          };

          // 🔹 Add dynamic family members
          for (int i = 0; i < familyControllers.length; i++) {
            updateData["familymember${i + 1}"] =
                familyControllers[i]['name']!.text;
            updateData["familymember${i + 1}_dob"] =
                familyControllers[i]['dob']!.text;
            updateData["familymember${i + 1}_community_date"] =
                familyControllers[i]['communityDate']!.text;
            updateData["familymember${i + 1}_baptism_date"] =
                familyControllers[i]['baptismDate']!.text;
          }

          // 🔹 Remove old family members beyond current count
          final oldDoc = await firestore
              .collection("church_members")
              .doc(widget.i)
              .get();
          if (oldDoc.exists) {
            final oldData = oldDoc.data()!;
            int index = familyControllers.length + 1;
            while (oldData.containsKey("familymember$index")) {
              updateData["familymember$index"] = FieldValue.delete();
              updateData["familymember${index}_dob"] = FieldValue.delete();
              updateData["familymember${index}_community_date"] =
                  FieldValue.delete();
              updateData["familymember${index}_baptism_date"] =
                  FieldValue.delete();
              index++;
            }
          }

          await firestore
              .collection("church_members")
              .doc(widget.i)
              .update(updateData);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Family updated successfully")),
          );

          searchKey.currentState?.updateShowedit("0");
        },
        style: ElevatedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            backgroundColor: Color(0xFF2DB4EB)

            ),
        child: const Text(
          "UPDATE",
          style: TextStyle(
              color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
