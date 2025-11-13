import 'package:flutter/material.dart';

class PendingScreen extends StatefulWidget {
  const PendingScreen({super.key});

  @override
  State<PendingScreen> createState() => _PendingScreenState();
}
enum Options{
  paid,
  unpaid
}

class _PendingScreenState extends State<PendingScreen> {
  
    Options ? selectedOptions=Options.paid;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Container(
            width: 1022,
            height:631,
           color: Color(0xFFF9F9F9),
           child: Column(
            children: [

                 Padding(
                   padding:EdgeInsets.only(top: 43),
                   child: Row(
                                   mainAxisAlignment: MainAxisAlignment.end,
                                   children: [
                    SizedBox(
                      width: 145,
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  Color(0xFF2DB4EB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(3)
                          ),
                        
                        ),
                        onPressed:(){
                          showDialog(
  context: context,
  builder: (context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(),
      content: SizedBox(
        width: 690,
        height: 440,
        child: Padding(
          padding: EdgeInsets.only(top: 40, left: 73),
          child: StatefulBuilder( 
            builder: (context, setStateDialog) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 247,
                        height: 63,
                        child: TextField(
                          decoration: InputDecoration(
                              hintStyle: TextStyle(
                              color: Color(0xFFACACAC)
                            ),
                            hintText: 'பாக்கியின் பெயர்',
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFCACACA),
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFCACACA),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 21),
                      SizedBox(
                        width: 247,
                        height: 63,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'எடுத்த நாள்',
                            hintStyle: TextStyle(
                              color: Color(0xFFACACAC)
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFCACACA),
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFFCACACA),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: 247,
                    height: 63,
                    child: TextField(
                      decoration: InputDecoration(
                          hintStyle: TextStyle(
                              color: Color(0xFFACACAC)
                            ),
                        hintText: 'எடுத்த தொகை',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFCACACA),
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFCACACA),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  RadioListTile<Options>(
                   selectedTileColor: Color.fromARGB(255, 3, 17, 23), 
                    title: Text("Paid"),
                    
            contentPadding: EdgeInsets.zero, 
                              value: Options.paid,
                              splashRadius: 0,
            hoverColor: Colors.transparent,
            tileColor: Colors.transparent,
                              groupValue: selectedOptions,
                              onChanged: (Options? option) {
                                setStateDialog(() {
                                  selectedOptions = option;
                                });
                              },
                            ),
                  RadioListTile<Options>(
                  selectedTileColor: Color.fromARGB(255, 2, 11, 15), 
                     splashRadius: 0,
            hoverColor: Colors.transparent,
            
            contentPadding: EdgeInsets.zero, 
            tileColor: Colors.transparent,
                              title: Text("Unpaid"),
                              value: Options.unpaid,
                              groupValue: selectedOptions,
                              onChanged: (Options? option) {
                                setStateDialog(() {
                                  selectedOptions = option;
                                });
                              },
                            ),

                          SizedBox(height: 86,),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(
  width: 117,
  height: 45,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white, // for cancel
      foregroundColor: const Color(0xFF2DB4EB),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
        side: const BorderSide(width: 1, color: Color(0xFF2DB4EB)),
      ),
    ).copyWith(
      // 🔥 disable hover / focus / splash
      overlayColor: MaterialStateProperty.all(Colors.transparent),
      shadowColor: MaterialStateProperty.all(Colors.transparent),
      surfaceTintColor: MaterialStateProperty.all(Colors.transparent),
    ),
    onPressed: () {},
    child: const Text(
      "Cancel",
      style: TextStyle(
        color: Color(0xFF2DB4EB),
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    ),
  ),
),

                              SizedBox(width: 15,),
                              SizedBox(
                                width: 117,
                                height: 45,
                                child: ElevatedButton(
                                  
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF2DB4EB),
                                    shape: RoundedRectangleBorder(

                                      borderRadius: BorderRadius.circular(5),
                                      
                                      side: BorderSide(

                                        width: 1,
                                        color: Color(0xFF2DB4EB),
                                      )
                                      
                                    )
                                  ).copyWith(
      // 🔥 disable hover / focus / splash
      overlayColor: MaterialStateProperty.all(Colors.transparent),
      shadowColor: MaterialStateProperty.all(Colors.transparent),
      surfaceTintColor: MaterialStateProperty.all(Colors.transparent),
    ),
                                  onPressed: (){}, child: Text("Submit",style: TextStyle(
                                    color:  Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14
                                  ),)),
                              ),
                          
                          
                            ],
                          )
                ],
              );
            },
          ),
        ),
      ),
    );
  },
);


                        },
                         child:Text("+ Add pending",style: TextStyle(color:Color(0xFFFFFFFF),fontSize:13),)),
                    ),
                    SizedBox(width: 10,),
                      SizedBox(
                      width: 145,
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  Color(0xFF2DB4EB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(3)
                          ),
                        
                        ),
                        onPressed:(){},
                         child:Text("View pending",style: TextStyle(color:Color(0xFFFFFFFF),fontSize:13),)),
                    ),
                    SizedBox(width: 20,),
                    Padding(
                      padding: EdgeInsets.only(right: 46,bottom: 12),
                      child: SizedBox(
                        height: 24,
                        width: 24,
                        child: IconButton(onPressed: (){},icon: Icon(Icons.edit))),
                    ),
                                   ],
                                 ),
                 ),

              Padding(
                padding:EdgeInsets.only(left: 31,bottom: 17),
                child: Row(
                  children: [
                    Container(
                      width: 2,
                      height: 19,
                      decoration: BoxDecoration(
                       color:  Color(0xFF2DB4EB)
                    
                      ),
                    ),
                    SizedBox(width: 5,),
                    Text("001",style: TextStyle(color: const Color(0xFF000000),
                    fontSize: 20,
),),
                  ],
                ),
              ),
               SizedBox(height: 21,),
              Padding(
                padding:EdgeInsets.only(left: 31),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                       Row(
                        children: [
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Family Head Name:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                              SizedBox(height: 5,),
                               Text ("Blesslin",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                            ],
                           ),
                           SizedBox(width: 75,),

                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Contact Number:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                              SizedBox(height: 5,),
                               Text ("9361985499",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                            Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Date of joining:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Date of Birth:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),))
                            ],
                           ),
                        ],
                       ),
                       SizedBox(height: 25,),

                       Row(
                        children: [
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Communion date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),

                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Baptism date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                            Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Marriage date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                        ],
                       ),
                       SizedBox(height: 15,),
                       Divider(
                        thickness: 1,
                        color:const Color(0xFFDDDDDD),
                       ),
                       SizedBox(height: 15,),
                         Row(
                        children: [
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Spouse name:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                              SizedBox(height: 5,),
                               Text ("Stella mary",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                            ],
                           ),
                           SizedBox(width: 75,),

                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Date of Birth:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                            Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Communion date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Marriage date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),))
                            ],
                           ),
                        ],
                       ),
                       SizedBox(height: 25,),
                        Row(
                        children: [
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Baptism date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                        ],
                       ),
                       SizedBox(height: 15,),
                       Divider(
                        thickness: 1,
                        color:const Color(0xFFDDDDDD),
                       ),
                       SizedBox(height: 15,),
                        
                         Row(
                        children: [
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Family member 1:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                              SizedBox(height: 5,),
                               Text ("Victor issac",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                            ],
                           ),
                           SizedBox(width: 75,),

                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Date of Birth:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),),),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                            Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Communion date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                           SizedBox(width: 75,),
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text ("Marriage date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),))
                            ],
                           ),
                        ],
                       ),
                       SizedBox(height: 25,),
                          Row(
                        children: [
                           Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Baptism date:",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                              SizedBox(height: 5,),
                               Text ("00/00/0000",style: TextStyle(fontSize: 13,color:Color(0xFF000000),)),
                            ],
                           ),
                        ],
                       ),
                  ],
                ),
              )
              
            ],
           ),
          ),
        
        )
      ),
    );
  }
}