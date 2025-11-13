import 'package:flutter/material.dart';

class PaidUnpaid extends StatefulWidget {
  const PaidUnpaid({super.key});

  @override
  State<PaidUnpaid> createState() => _PaidUnpaidState();
}

class _PaidUnpaidState extends State<PaidUnpaid> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child:Center(
          child: Padding(
            padding:EdgeInsets.only(left: 23,top: 40),
            child: Container(
              width:1033,
              height: 824,
              color: Color(0xFFFAFAFA),
            child: Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding:EdgeInsets.only(top: 52,left: 201),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Column(
                          children: [
                            Text("Paid Name List",style: TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w600,fontSize: 16
),),  
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 201,),
                 Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Column(
                        children: [
                          Container(
                            height:624,
                            child: VerticalDivider(
                                     thickness: 2,
                                     width: 2,
                                    color:  Color(0xFFC8C8C8),

                            ),
                          ) 
                        ],
                      ),
                    )
                  ],
                ),
          SizedBox(width: 190,),
           Column(
                  children: [
                    Padding(
                      padding:EdgeInsets.only(top: 52),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Column(
                          children: [
                            Text("Unpaid Name List",style: TextStyle(color: Color(0xFF000000),
                                   fontWeight: FontWeight.w600,fontSize: 16),),  
                          ],
                        ),
                      ),
                    )
                  ],
                ),

              ],
            ),
            ),
          ),
        )),
    );
  }
}