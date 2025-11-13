import 'package:flutter/material.dart';

class OfficialMembersPage extends StatelessWidget {
  const OfficialMembersPage({super.key});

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
    
    final size = MediaQuery.of(context).size;
    final isMobile = screenWidth < 700;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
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
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Title
                  Text(
                    "Official Members of Pastorate",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 22 : 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  const SizedBox(height: 25),
          
                  // Responsive grid
                  Expanded(
                    child: LayoutBuilder(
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
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: isMobile ? 3.5 : 3,
                          ),
                          itemCount: members.length,
                          itemBuilder: (context, index) {
                            return _buildMemberCard(members[index]);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Card UI for each member
  Widget _buildMemberCard(String name) {
    return Container(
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
      child: Center(
        child: ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.blueAccent.withOpacity(0.1),
            child: const Icon(Icons.person, color: Colors.blueAccent, size: 26),
          ),
          title: Text(
            name,
            textAlign: TextAlign.start,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}