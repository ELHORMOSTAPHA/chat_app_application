import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("hello", style: TextStyle(color: Colors.red)),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          decoration: BoxDecoration(),
          width: 500,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                for (int i = 1; i < 24; i++)
                  Container(
                    width: 50,
                    height: 50,

                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(200)),
                      color: i % 2 == 0 ? Colors.green : Colors.red,
                    ),
                    child: Row(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
