import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            backgroundColor: const Color.fromRGBO(31, 29, 30, 1),
            appBar: AppBar(
                backgroundColor: const Color(0xFF1f1d1d),
                //title: Text('My Page'),
                leading: IconButton(
                  iconSize: 29,
                  color: const Color(0xFF7d2775),
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                )),
            body:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1f1d1e),
                    borderRadius: BorderRadiusDirectional.circular(10),
                  ),
                  width: 300.0,
                  height: 90.0,
                  constraints: const BoxConstraints.tightFor(
                    width: 300.0,
                    height: 90.0,
                  ),
                  padding: const EdgeInsets.all(5),
                  //alignment: Alignment.center,
                  child: const Column(children: [
                    Text(
                      'Video Editor',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontFamily: 'Impact'),
                      textAlign: TextAlign.center,
                    ),
                  ])),
              const Divider(
                color: Color(0xFF1f1d1e),
                height: 5,
              ),
              // Control overall button size

              // Positioned image with desired size

              // Positioned text with padding and alignment

              SizedBox(
                height: 150,
                width: 320,
                child: IconButton(
                  onPressed: () {
                    // Your action when the button is pressed
                  },
                  icon: Image.asset('images/Item (2).png'),
                  iconSize: 45.0,
                  // Adjust size as needed
                  color: Colors.white, // Customize color if needed
                ),
              ),
               SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 150,
                width: 320,
                child: IconButton(
                  onPressed: () {
                    // Your action when the button is pressed
                  },
                  icon: Image.asset('images/Item (3).png'),
                  iconSize: 45.0, // Adjust size as needed
                  color: Colors.white, // Customize color if needed
                ),
              ),
              
              SizedBox(
                height: 10),
              SizedBox(
                height: 150,
                width: 320,
                child: IconButton(
                  onPressed: () {
                    // Your action when the button is pressed
                  },
                  icon: Image.asset('images/Item (4).png'),
                  iconSize: 45.0, // Adjust size as needed
                  color: Colors.white, // Customize color if needed
                ),
              ),
              Spacer(),
            ])));
  }
}
