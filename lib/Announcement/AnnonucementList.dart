import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Annonucementlist extends StatefulWidget {
  const Annonucementlist({super.key});

  @override
  State<Annonucementlist> createState() => _AnnonucementlistState();
}

class _AnnonucementlistState extends State<Annonucementlist> {
  List<String> AnnouncementName = [];
  List<String> AnnouncementDate = [];
  List<String> AnnouncementDesc = [];

  int? selectedIndex; // <-- moved here so it persists between rebuilds

  @override
  void initState() {
    getdata();
    super.initState();
  }

  getdata() async {
    final firestore = FirebaseFirestore.instance;
    final res = await firestore.collection("Announcements").get();

    for (var data in res.docs) {
      AnnouncementName.add(data.data()['Announcement_name']);
      AnnouncementDate.add(data.data()['Date']);
      AnnouncementDesc.add(data.data()['Description']);
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: size.height,
        width: size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/church.png"),
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Announcement Details :",
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 200,
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          searchKey.currentState?.updaetAnnouncement();
                        },
                        child: Text("+ Add Announcement"),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(2),
                    3: FlexColumnWidth(2),
                  },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(
                        color: Colors.lightBlue.withOpacity(0.2),
                      ),
                      children: [
                        tableCell("No"),
                        tableCell("Announcement Name"),
                        tableCell("Announcement Date"),
                        tableCell("Announcement Description"),
                      ],
                    ),
                    for (int i = 0; i < AnnouncementDate.length; i++)
                      TableRow(
                        decoration: BoxDecoration(color: Colors.white),
                        children: [
                          tableCell((i + 1).toString()),
                          tableCell(AnnouncementName[i]),
                          tableCell(AnnouncementDate[i]),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex =
                                          (selectedIndex == i) ? null : i;
                                    });
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "View Description",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold
                                        ),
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
                                    margin: EdgeInsets.only(top: 10),
                                    padding: EdgeInsets.all(28),
                                    decoration: BoxDecoration(
                                    
                                      border: Border.all(color: Colors.black,width: 0.3),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Text(
                                      AnnouncementDesc[i],
                                      style: TextStyle(fontSize: 13),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget tableCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 14),
      ),
    );
  }
}


