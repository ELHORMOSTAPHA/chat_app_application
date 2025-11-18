import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int i = 0;
  bool active = false;
  String? Language = "java";
  bool basket = false;
  bool tenis = false;
  bool football = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "mostapha elhor app",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: ListView(
          children: [
            Container(
              height: 200,
              width: 500,
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  TextField(
                    enabled: false,
                    onChanged: (val) {
                      print(val);
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      icon: Icon(Icons.person),
                      hint: Text("enter you email"),
                      label: Text("Email"),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.only(top: 50),
                  height: 500,
                  width: 500,
                  color: Colors.white,
                  child: Stack(
                    alignment: AlignmentGeometry.center,
                    clipBehavior: Clip.none,
                    children: [
                      Container(width: 500, height: 500, color: Colors.red),
                      Container(width: 200, height: 100, color: Colors.blue),
                      Positioned(
                        top: -50,
                        left: 0,
                        child: Container(
                          width: 100,
                          height: 90,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text("chose your favirate sport!"),
                    CheckboxListTile(
                      value: basket,
                      onChanged: (val) {
                        setState(() {
                          basket = !basket;
                        });
                      },
                      title: Text("basket"),
                    ),
                    CheckboxListTile(
                      value: football,
                      onChanged: (val) {
                        setState(() {
                          football = !football;
                        });
                      },
                      title: Text("football"),
                    ),
                    CheckboxListTile(
                      value: tenis,
                      onChanged: (val) {
                        setState(() {
                          tenis = !tenis;
                        });
                      },
                      title: Text("tenis"),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 500,
                      color: Colors.red,
                      child: SwitchListTile(
                        title: Text("status"),
                        value: active,
                        onChanged: (val) {
                          setState(() {
                            active = !active;
                          });
                        },
                      ),
                    ),
                    Container(
                      width: 500,
                      height: 250,
                      child: Column(
                        children: [
                          Text("chose you favirote language programing!"),
                          RadioListTile(
                            title: Text(
                              "javascript",
                              style: TextStyle(color: Colors.black),
                            ),
                            onChanged: (val) {
                              setState(() {
                                Language = "javascript";
                              });
                            },
                            value: "javascript",
                            groupValue: Language,
                          ),
                          RadioListTile(
                            title: Text(
                              "css",
                              style: TextStyle(color: Colors.black),
                            ),
                            value: "css",
                            onChanged: (val) {
                              setState(() {
                                Language = "css";
                              });
                            },
                            groupValue: Language,
                          ),
                          RadioListTile(
                            title: Text(
                              "python",
                              style: TextStyle(color: Colors.black),
                            ),
                            value: "python",
                            onChanged: (val) {
                              setState(() {
                                Language = "python";
                              });
                            },
                            groupValue: Language,
                          ),
                          RadioListTile(
                            title: Text(
                              "java",
                              style: TextStyle(color: Colors.black),
                            ),
                            value: "java",
                            onChanged: (val) {
                              setState(() {
                                Language = "java";
                              });
                            },
                            groupValue: Language,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 50,

                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(1000),
                      ),
                      child: IconButton(
                        onPressed: () {
                          print('add');
                          setState(() {
                            i++;
                          });
                        },
                        color: Colors.white,
                        icon: Icon(Icons.add),
                      ),
                    ),
                    Text(
                      "$i",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      width: 50,

                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(1000),
                      ),
                      child: IconButton(
                        onPressed: () {
                          print('mince');
                          setState(() {
                            i--;
                          });
                        },
                        color: Colors.white,
                        icon: Icon(Icons.remove),
                      ),
                    ),
                    Container(
                      child: Icon(
                        Icons.star,
                        size: 50,
                        color: i.isEven ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 500,
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(),
                  ),
                  child: Text(
                    "Mostapha el hor",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                ),
                Container(
                  width: 500,
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(),
                  ),
                  child: Text(
                    "Mostapha el hor Mostapha el hor Mostapha el hor Mostapha el horMostapha el hor",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  width: 500,
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 30,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star),
                          Icon(Icons.star),
                          Icon(Icons.star),
                          Icon(Icons.star),
                          Icon(Icons.star),
                        ],
                      ),
                      Text("170 views"),
                    ],
                  ),
                ),
                Container(
                  width: 500,
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 30,
                    children: [
                      Column(
                        children: [
                          Icon(Icons.save),
                          Text("save"),
                          Text("25 min"),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.save),
                          Text("save"),
                          Text("25 min"),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.save),
                          Text("save"),
                          Text("25 min"),
                        ],
                      ),
                    ],
                  ),
                ),
                MaterialButton(
                  onPressed: () {},
                  child: Text(
                    "click on me",
                    style: TextStyle(color: Colors.white),
                  ),
                  shape: CircleBorder(),
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// class MyApp extends StatelessWidget {
//   MyApp({super.key});
//   final List employes = [
//     {"name": "mostapha"},
//     {"name": "ahcraf"},
//     {"name": "dfa"},
//     {"name": "rr1"},
//     {"name": "dfa"},
//     {"name": "mostapha"},
//   ];
//   final List items = [
//     {
//       "leading": "leading 1",
//       "title": "title 1",
//       "subtitle": "subtitle 1",
//       "trailing": "trailing 1",
//     },
//     {
//       "leading": "leading 2",
//       "title": "title 2",
//       "subtitle": "subtitle 2",
//       "trailing": "trailing 2",
//     },
//     {
//       "leading": "leading 3",
//       "title": "title 3",
//       "subtitle": "subtitle 3",
//       "trailing": "trailing 3",
//     },
//     {
//       "leading": "leading 3",
//       "title": "title 3",
//       "subtitle": "subtitle 3",
//       "trailing": "trailing 3",
//     },
//     {
//       "leading": "leading 3",
//       "title": "title 3",
//       "subtitle": "subtitle 3",
//       "trailing": "trailing 3",
//     },
//     {
//       "leading": "leading 3",
//       "title": "title 3",
//       "subtitle": "subtitle 3",
//       "trailing": "trailing 3",
//     },
//     {
//       "leading": "leading 3",
//       "title": "title 3",
//       "subtitle": "subtitle 3",
//       "trailing": "trailing 3",
//     },
//   ];
//   int i = 0;
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             "mostapha elhor app",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 30,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           centerTitle: true,
//           backgroundColor: Colors.blue,
//         ),
//         body: Column(
//           children: [
//             Container(
//               width: 500,
//               height: 500,
//               child: Column(
//                 children: [
//                   Container(
//                     width: 50,

//                     margin: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.green,
//                       borderRadius: BorderRadius.circular(1000),
//                     ),
//                     child: IconButton(
//                       onPressed: () {
//                         print('add');
//                         i++;
//                       },
//                       color: Colors.white,
//                       icon: Icon(Icons.add),
//                     ),
//                   ),
//                   Text(
//                     "$i",
//                     style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//                   ),
//                   Container(
//                     width: 50,

//                     margin: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.red,
//                       borderRadius: BorderRadius.circular(1000),
//                     ),
//                     child: IconButton(
//                       onPressed: () {
//                         print('mince');
//                         i--;
//                       },
//                       color: Colors.white,
//                       icon: Icon(Icons.remove),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               width: 500,
//               margin: EdgeInsets.all(10),
//               padding: EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.grey,
//                 border: Border.all(),
//               ),
//               child: Text(
//                 "Mostapha el hor",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 25,
//                 ),
//               ),
//             ),
//             Container(
//               width: 500,
//               margin: EdgeInsets.all(10),
//               padding: EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.grey,
//                 border: Border.all(),
//               ),
//               child: Text(
//                 "Mostapha el hor Mostapha el hor Mostapha el hor Mostapha el horMostapha el hor",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             Container(
//               width: 500,
//               margin: EdgeInsets.all(10),
//               padding: EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.grey,
//                 border: Border.all(),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 spacing: 30,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(Icons.star),
//                       Icon(Icons.star),
//                       Icon(Icons.star),
//                       Icon(Icons.star),
//                       Icon(Icons.star),
//                     ],
//                   ),
//                   Text("170 views"),
//                 ],
//               ),
//             ),
//             Container(
//               width: 500,
//               margin: EdgeInsets.all(10),
//               padding: EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.grey,
//                 border: Border.all(),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 spacing: 30,
//                 children: [
//                   Column(
//                     children: [Icon(Icons.save), Text("save"), Text("25 min")],
//                   ),
//                   Column(
//                     children: [Icon(Icons.save), Text("save"), Text("25 min")],
//                   ),
//                   Column(
//                     children: [Icon(Icons.save), Text("save"), Text("25 min")],
//                   ),
//                 ],
//               ),
//             ),
//             MaterialButton(
//               onPressed: () {},
//               child: Text("click on me", style: TextStyle(color: Colors.white)),
//               shape: CircleBorder(),
//               color: Colors.red,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   // Widget build(BuildContext context) {
//   //   return MaterialApp(
//   //     home: Scaffold(
//   //       floatingActionButtonLocation: FloatingActionButtonLocation.centerTop,
//   //       floatingActionButton: FloatingActionButton(
//   //         onPressed: () {
//   //           print("stop no");
//   //         },
//   //         backgroundColor: Colors.blue,
//   //         shape: CircleBorder(),
//   //         child: Icon(
//   //           Icons.add,
//   //           color: Colors.white,
//   //           fontWeight: FontWeight.bold,
//   //           size: 30,
//   //         ),
//   //       ),
//   //       appBar: AppBar(
//   //         centerTitle: true,
//   //         title: Text(
//   //           "dashboard",
//   //           style: TextStyle(
//   //             color: Colors.black,
//   //             fontSize: 30,
//   //             fontWeight: FontWeight.bold,
//   //           ),
//   //         ),
//   //         backgroundColor: Colors.grey,
//   //       ),
//   //       body: ListView(
//   //         children: [
//   //           Column(
//   //             children: [
//   //               MaterialButton(
//   //                 color: Colors.red,
//   //                 padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
//   //                 onLongPress: () {
//   //                   print("take off ur hand ");
//   //                 },
//   //                 textColor: Colors.white,
//   //                 // padding: sym,
//   //                 onPressed: () {
//   //                   print("hey stop");
//   //                 },
//   //                 child: Text("click on me"),
//   //               ),
//   //               Container(
//   //                 width: 500,
//   //                 padding: EdgeInsets.all(10),
//   //                 margin: EdgeInsets.all(10),
//   //                 decoration: BoxDecoration(
//   //                   color: Color(0xffE6F0FA),
//   //                   border: Border.all(
//   //                     color: Colors.black,
//   //                     width: 2,
//   //                     style: BorderStyle.solid,
//   //                   ),
//   //                 ),
//   //                 child: Text(
//   //                   "mostpaha el hor",
//   //                   textAlign: TextAlign.center,
//   //                   style: TextStyle(color: Color(0xff67717B)),
//   //                 ),
//   //               ),
//   //               Container(
//   //                 width: 500,
//   //                 padding: EdgeInsets.all(10),
//   //                 margin: EdgeInsets.all(10),
//   //                 decoration: BoxDecoration(
//   //                   color: Color(0xffE6F0FA),
//   //                   border: Border.all(
//   //                     color: Colors.black,
//   //                     width: 2,
//   //                     style: BorderStyle.solid,
//   //                   ),
//   //                 ),
//   //                 child: Text(
//   //                   "my name is mostapha i live in casablanca i'm software engennering the most and perfect and good one in the world",
//   //                   textAlign: TextAlign.center,
//   //                   style: TextStyle(color: Color(0xff67717B)),
//   //                 ),
//   //               ),
//   //               Container(
//   //                 width: 500,
//   //                 padding: EdgeInsets.all(10),
//   //                 margin: EdgeInsets.all(10),
//   //                 decoration: BoxDecoration(
//   //                   color: Color(0xffE6F0FA),
//   //                   border: Border.all(
//   //                     color: Colors.black,
//   //                     width: 2,
//   //                     style: BorderStyle.solid,
//   //                   ),
//   //                 ),
//   //                 child: Row(
//   //                   crossAxisAlignment: CrossAxisAlignment.center,
//   //                   spacing: 20,
//   //                   mainAxisAlignment: MainAxisAlignment.center,
//   //                   children: [
//   //                     Row(
//   //                       children: [
//   //                         for (int i = 0; i < 5; i++) Icon(Icons.star),
//   //                       ],
//   //                     ),
//   //                     Text("170 views"),
//   //                   ],
//   //                 ),
//   //               ),
//   //               Container(
//   //                 width: 500,
//   //                 padding: EdgeInsets.all(10),
//   //                 margin: EdgeInsets.all(10),
//   //                 decoration: BoxDecoration(
//   //                   color: Color(0xffE6F0FA),
//   //                   border: Border.all(
//   //                     color: Colors.black,
//   //                     width: 2,
//   //                     style: BorderStyle.solid,
//   //                   ),
//   //                 ),
//   //                 child: Row(
//   //                   mainAxisAlignment: MainAxisAlignment.center,
//   //                   spacing: 30,
//   //                   children: [
//   //                     Column(
//   //                       children: [
//   //                         Icon(Icons.save),
//   //                         Row(children: [Text("save")]),
//   //                         Row(children: [Text("25 min")]),
//   //                       ],
//   //                     ),
//   //                     Column(
//   //                       children: [
//   //                         Icon(Icons.save),
//   //                         Row(children: [Text("save")]),
//   //                         Row(children: [Text("25 min")]),
//   //                       ],
//   //                     ),
//   //                     Column(
//   //                       children: [
//   //                         Icon(Icons.save),
//   //                         Row(children: [Text("save")]),
//   //                         Row(children: [Text("25 min")]),
//   //                       ],
//   //                     ),
//   //                   ],
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //           Container(
//   //             height: 300,
//   //             color: Colors.red,
//   //             child: Row(
//   //               children: [
//   //                 Expanded(flex: 2, child: Container(color: Colors.black)),
//   //                 Expanded(flex: 1, child: Container(color: Colors.white)),
//   //                 Expanded(flex: 1, child: Container(color: Colors.black)),
//   //                 Expanded(flex: 1, child: Container(color: Colors.white)),
//   //               ],
//   //             ),
//   //           ),
//   //           Row(
//   //             children: [
//   //               Container(width: 100, color: Colors.red),
//   //               Container(width: 100, color: Colors.red),
//   //               Container(width: 100, color: Colors.red),
//   //             ],
//   //           ),
//   //           Container(
//   //             width: 500,
//   //             height: 200,
//   //             alignment: Alignment.center,
//   //             color: Colors.amber,
//   //             child: IconButton(
//   //               onPressed: () {},
//   //               icon: Icon(Icons.person),
//   //               iconSize: 100,
//   //               color: Colors.blue,
//   //             ),
//   //           ),
//   //           Container(
//   //             width: 500,
//   //             height: 200,
//   //             alignment: Alignment.center,

//   //             child: Icon(Icons.person, size: 100, color: Colors.blue),
//   //             color: Colors.amber,
//   //           ),
//   //           Container(
//   //             width: 500,
//   //             height: 500,
//   //             color: Colors.white,
//   //             child: ListView.builder(
//   //               itemCount: items.length,
//   //               itemBuilder: (context, i) {
//   //                 return Card(
//   //                   shape: RoundedRectangleBorder(
//   //                     borderRadius: BorderRadius.circular(40),
//   //                   ),
//   //                   margin: EdgeInsets.only(top: 10, left: 10, right: 10),
//   //                   elevation: 4,
//   //                   color: Colors.red,
//   //                   child: ListTile(
//   //                     isThreeLine: true,
//   //                     leading: Text(items[i]["leading"]),
//   //                     title: Text(items[i]["title"]),
//   //                     subtitle: Text(items[i]["subtitle"]),
//   //                     trailing: Text(items[i]["trailing"]),

//   //                     onLongPress: () {
//   //                       print('take off you cursro ');
//   //                     },
//   //                     onTap: () {
//   //                       print("you did click on ${i + 1}");
//   //                     },
//   //                   ),
//   //                 );
//   //               },
//   //             ),
//   //           ),

//   //           Container(
//   //             color: Colors.amber,

//   //             height: 200,
//   //             child: GridView.count(
//   //               reverse: true,
//   //               shrinkWrap: true,
//   //               scrollDirection: Axis.vertical,
//   //               crossAxisSpacing: 2,
//   //               mainAxisSpacing: 2,
//   //               crossAxisCount: 3,
//   //               children: [
//   //                 Container(color: Colors.red),
//   //                 Container(color: Colors.black),
//   //                 Container(color: Colors.black),
//   //                 Container(color: Colors.green),
//   //                 Container(color: Colors.green),
//   //                 Container(color: Colors.redAccent),
//   //                 Container(color: Colors.black),
//   //                 Container(color: Colors.green),
//   //                 Container(color: Colors.black),
//   //                 Container(color: Colors.green),
//   //                 Container(
//   //                   width: 100,
//   //                   height: 100,
//   //                   color: const Color.fromARGB(255, 96, 33, 107),
//   //                 ),
//   //               ],
//   //             ),
//   //           ),
//   //           Container(
//   //             color: Colors.white,
//   //             height: 500,
//   //             child: Text("data", style: TextStyle(color: Colors.white)),
//   //           ),
//   //           Container(
//   //             color: Colors.black,
//   //             height: 500,
//   //             child: Text("data", style: TextStyle(color: Colors.white)),
//   //           ),
//   //           Container(
//   //             child: ListView.separated(
//   //               shrinkWrap: true,
//   //               physics: NeverScrollableScrollPhysics(),
//   //               separatorBuilder: (context, i) {
//   //                 return Divider(color: Colors.amber, thickness: 4);
//   //               },
//   //               scrollDirection: Axis.vertical,
//   //               itemCount: employes.length,
//   //               itemBuilder: (context, i) {
//   //                 return Container(
//   //                   width: 200,
//   //                   height: 200,
//   //                   decoration: BoxDecoration(color: Colors.black),
//   //                   child: Text(
//   //                     employes[i]["name"],
//   //                     style: TextStyle(color: Colors.white),
//   //                   ),
//   //                 );
//   //               },
//   //             ),
//   //           ),
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }
// }
