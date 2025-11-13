import 'package:churchproject/search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AnnonucementPage extends StatefulWidget {
  const AnnonucementPage({super.key});

  @override
  State<AnnonucementPage> createState() => _AnnonucementPageState();
}

class _AnnonucementPageState extends State<AnnonucementPage> {
  final Aname = TextEditingController();
  final DAName = TextEditingController();
  final Descontoller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/church.png"),
              ),
            ),
          ),

          // Foreground form
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Announcements:",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Row for name & date
                  Padding(
                    padding: const EdgeInsets.only(top: 30, left: 105),
                    child: Row(
                      children: [
                        fixedTextField("Announcement Name", controller: Aname),
                        const SizedBox(width: 60),
                        fixedTextField(
                            "Date of Announcement", controller: DAName),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Description field
                  Padding(
                    padding: const EdgeInsets.only(left: 105, top: 20),
                    child: fixedTextField2("Description...",
                        controller: Descontoller),
                  ),
                  const SizedBox(height: 20),

                  // Buttons row
                  Padding(
                    padding: const EdgeInsets.only(left: 105, top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Upload button
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[350],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                            elevation: 6,
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.add, color: Colors.black),
                              SizedBox(width: 8),
                              Text(
                                "upload",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),

                        // Cancel button
                        ElevatedButton(
                          onPressed: () {
                            Aname.clear();
                            DAName.clear();
                            Descontoller.clear();
                             searchKey.currentState?.updaetAnnouncement();
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                            elevation: 5,
                            side:
                                const BorderSide(color: Colors.blue, width: 1),
                          ),
                          child: const Text(
                            "cancel",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 25),

                        // Submit button
                        ElevatedButton(
                          onPressed: () async {
                            try {
                              if (DAName.text.isEmpty ||
                                  Descontoller.text.isEmpty ||
                                  Aname.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text("Please Enter Above Fields!"),
                                  ),
                                );
                                return;
                              }

                              final firestore = FirebaseFirestore.instance;
                              final date = DAName.text;

                              await firestore
                                  .collection("Announcements")
                                  .add({
                                'Announcement_name': Aname.text,
                                'Date': DAName.text,
                                'Description': Descontoller.text,
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      "Announcement added successfully"),
                                ),
                              );

                              Aname.clear();
                              Descontoller.clear();
                              DAName.clear();
                                searchKey.currentState?.updaetAnnouncement();
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Something went wrong"),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                            elevation: 5,
                            side:
                                const BorderSide(color: Colors.blue, width: 1),
                          ),
                          child: const Text(
                            "SUBMIT",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Fixed width text field
  Widget fixedTextField(String hintText,
      {required TextEditingController controller}) {
    return SizedBox(
      width: 300,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Colors.black, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black, width: 1.5),
          ),
        ),
      ),
    );
  }

  // Fixed width large text field
  Widget fixedTextField2(String hintText,
      {required TextEditingController controller}) {
    return SizedBox(
      width: 600,

      child: TextField(
        maxLines: 9,
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          alignLabelWithHint: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Colors.black, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black, width: 1.5),
          ),
        ),
      ),
    );
  }
}
