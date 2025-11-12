import 'package:flutter/material.dart';

class OfficialMembersPage extends StatelessWidget {
  const OfficialMembersPage({super.key});

  final List<String> dcs = const [
    "A. எபினேசர் கோயில்பிள்ளை",
    "W. வில்சன் துரை",
  ];

  final List<String> treasurers = const [
    "R. ரிச்சர்ட் ஜேம்ஸ் பீட்டர்",
  ];

  final List<String> secretaries = const [
    "T. பாக்கியராஜ்",
  ];

  final List<String> members = const [
    "S. ஜெபராஜ்",
    "D. யோவான்",
    "D. முத்துக்குமார்",
    "N. கோயில்ராஜ்",
    "D. அந்தோணிராஜ்",
    "Y. ஜெயக்குமார்",
    "R. நிக்சன்",
    "R. ஏசுபாதம்",
    "C. வினில்",
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFFCFCFC),
            image: DecorationImage(
              opacity: 0.5,
              image: AssetImage('assets/images/church.png'),
              fit: BoxFit.none,
              alignment: Alignment.topCenter,
            ),
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 12.0 : 24.0,
                vertical: isMobile ? 16.0 : 24.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // Main title
                  Text(
                    "Pastorate Officials",
                    style: TextStyle(
                      fontSize: isMobile ? 22 : 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),

                  SizedBox(height: isMobile ? 25 : 50),

                  _buildCenteredSection("DCs of Pastorate", dcs, isMobile),
                  SizedBox(height: isMobile ? 25 : 50),
                  _buildCenteredSection("Treasurer of Pastorate", treasurers, isMobile),
                  SizedBox(height: isMobile ? 25 : 50),
                  _buildCenteredSection("Secretary of Pastorate", secretaries, isMobile),
                  SizedBox(height: isMobile ? 30 : 60),

                  // Section title
                  Center(child: _buildSectionTitle("Official Members of Pastorate", isMobile)),
                  SizedBox(height: isMobile ? 20 : 40),

                  _buildResponsiveMemberGrid(isMobile),
                  SizedBox(height: isMobile ? 30 : 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ✅ Centered section for DC / Treasurer / Secretary
  Widget _buildCenteredSection(String title, List<String> names, bool isMobile) {
    return Column(
      children: [
        _buildSectionTitle(title, isMobile),
        SizedBox(height: isMobile ? 12 : 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: isMobile ? 10 : 15,
          runSpacing: 12,
          children: names
              .map((name) => _buildMemberCard(name, fixed: !isMobile, isMobile: isMobile))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, bool isMobile) {
    return Text(
      title,
      style: TextStyle(
        fontSize: isMobile ? 18 : 22,
        fontWeight: FontWeight.bold,
        color: Colors.blueGrey,
      ),
    );
  }

  Widget _buildResponsiveMemberGrid(bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount;
        if (constraints.maxWidth > 1200) {
          crossAxisCount = 4;
        } else if (constraints.maxWidth > 800) {
          crossAxisCount = 3;
        } else if (constraints.maxWidth > 500) {
          crossAxisCount = 2;
        } else {
          crossAxisCount = 1;
        }

        return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: isMobile ? 15 : 25,
            mainAxisSpacing: isMobile ? 15 : 25,
            childAspectRatio: isMobile ? 3.8 : 3,
          ),
          itemCount: members.length,
          itemBuilder: (context, index) {
            return _buildMemberCard(members[index], isMobile: isMobile);
          },
        );
      },
    );
  }

  Widget _buildMemberCard(String name, {bool fixed = false, bool isMobile = false}) {
    return Container(
      width: fixed ? 280 : null,
      height: isMobile ? 80 : 90,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: isMobile ? 20 : 24,
            backgroundColor: Colors.blueAccent.withOpacity(0.1),
            child: Icon(Icons.person, color: Colors.blueAccent, size: isMobile ? 22 : 26),
          ),
          SizedBox(width: isMobile ? 10 : 18),
          Flexible(
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 16 : 18,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
