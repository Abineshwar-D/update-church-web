import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChurchMember extends StatefulWidget {
  ChurchMember({super.key});

  @override
  State<ChurchMember> createState() => _ChurchMemberState();
}

class _ChurchMemberState extends State<ChurchMember> {
  int memberCount = 0;

  List<String> familyno = [];
  List<String> family_headname = [];
  List<String> contact_No = [];
  List<String> joined_date = [];
  List<String> DOB = [];
  List<String> docPaths = []; // store Firestore document paths

  final firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    fetchMemberCount();
    fetchFromDb();
  }

  Future<void> fetchMemberCount() async {
    final snapshot = await FirebaseFirestore.instance
        .collectionGroup('Details')
        .get();

    final familyIds = snapshot.docs
        .map((doc) => doc.reference.parent.parent!.id)
        .toSet();

    setState(() {
      memberCount = familyIds.length;
    });
  }

  void fetchFromDb() async {
    print("Fetching data...");

    final alldoc=await firestore.collection('church_members').get();

    for(var doc in alldoc.docs)
    {
      print(doc.data()['familyhead']);
    }

    final allDetailsSnap = await firestore.collectionGroup("Details").get();

    for (var doc in allDetailsSnap.docs) {
      if (doc.id == 'Familyhead') {
        final data = doc.data();

        setState(() {
          familyno.add(data['family_number']);
          family_headname.add(data['family_head_name']);
          contact_No.add(data['contact_number']);
          joined_date.add(data['Date_of_joining']);
          DOB.add(data['DOB']);
          docPaths.add(doc.reference.path); // save full path for direct update
        });
      }
    }

    print("Data loaded: ${family_headname.length} members");
  }

  void _showEditDialog(
    BuildContext context,
    int index,
    String familyNo,
    String headName,
    String contact,
    String joinDate,
    String dob,
  ) {
    final familyNoController = TextEditingController(text: familyNo);
    final headNameController = TextEditingController(text: headName);
    final contactController = TextEditingController(text: contact);
    final joinDateController = TextEditingController(text: joinDate);
    final dobController = TextEditingController(text: dob);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Member"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(controller: familyNoController, decoration: InputDecoration(labelText: "Family No.")),
                TextField(controller: headNameController, decoration: InputDecoration(labelText: "Family Head Name")),
                TextField(controller: contactController, decoration: InputDecoration(labelText: "Contact Number")),
                TextField(controller: joinDateController, decoration: InputDecoration(labelText: "Joined Date")),
                TextField(controller: dobController, decoration: InputDecoration(labelText: "D.O.B")),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                String path = docPaths[index];
                DocumentReference docRef = firestore.doc(path);

                await docRef.update({
                  "family_number": familyNoController.text,
                  "family_head_name": headNameController.text,
                  "contact_number": contactController.text,
                  "Date_of_joining": joinDateController.text,
                  "DOB": dobController.text,
                });

                setState(() {
                  familyno[index] = familyNoController.text;
                  family_headname[index] = headNameController.text;
                  contact_No[index] = contactController.text;
                  joined_date[index] = joinDateController.text;
                  DOB[index] = dobController.text;
                });

                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/images/church.png")),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 20),
                  Container(
                    margin: EdgeInsets.only(
                      left: size.width * 0.01,
                      top: size.height * 0.07,
                    ),
                    height: size.height / 9,
                    width: size.width * 0.16,
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.lightBlue, width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 15),
                        Text(
                          "\tTotal Chuch\n\t\t\tFamilies",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          height: 25,
                          width: 1,
                          color: Colors.black.withOpacity(0.6),
                        ),
                        SizedBox(width: 15),
                        Text(
                          memberCount.toString(),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w100,
                          ),
                        ),
                        Spacer()
                      ],
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.07),
                    child: SizedBox(
                      height: 50,
                      width: 180,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        onPressed: () {
                          searchKey.currentState?.updateState();
                        },
                        child: Text(
                          "+ Add Members",
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Table(
                    border: TableBorder(
                      horizontalInside: BorderSide.none,
                      verticalInside: BorderSide.none,
                    ),
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(2),
                      3: FlexColumnWidth(2),
                      4: FlexColumnWidth(2),
                      5: FlexColumnWidth(1),
                    },
                    children: [
                      TableRow(
                        decoration: BoxDecoration(color: Colors.lightBlue.withOpacity(0.2)),
                        children: [
                          tableCell("Family No."),
                          tableCell("Family Head Name"),
                          tableCell("Contact Number"),
                          tableCell("Joined Date"),
                          tableCell("D.O.B"),
                          tableCell("Edit"),
                        ],
                      ),
                      for (int i = 0; i < familyno.length; i++)
                        TableRow(
                          decoration: BoxDecoration(color: Colors.white),
                          children: [
                            tableCell(familyno[i]),
                            tableCell(family_headname[i]),
                            tableCell(contact_No[i]),
                            tableCell(joined_date[i]),
                            tableCell(DOB[i]),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: IconButton(
                                icon: Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  _showEditDialog(
                                    context,
                                    i,
                                    familyno[i],
                                    family_headname[i],
                                    contact_No[i],
                                    joined_date[i],
                                    DOB[i],
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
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
