import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          //  mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Center(
              child: Padding(
              padding: const EdgeInsets.only(right: 50),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                ),
                width: 280.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 280.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
              ),
            ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF283f41),
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                ),
                width: 280.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 280.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 50),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                ),
                width: 280.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 280.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF283f41),
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                ),
                width: 280.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 280.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 50),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                ),
                width: 280.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 280.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF283f41),
                  borderRadius: BorderRadiusDirectional.circular(15.0),
                ),
                width: 280.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 280.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
              ),
            ),
            
            const SizedBox(height: 34),
            Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFffffff),
                    width: 1.0,
                  ),
                  color: const Color(0xFF1f1d1e),
                  borderRadius: BorderRadiusDirectional.circular(23.0),
                ),
                width: 300.0,
                height: 55.0,
                constraints: const BoxConstraints.tightFor(
                  width: 300.0,
                  height: 55.0,
                ),
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 17, bottom: 17),
                child: const Stack(children: [
                  Text(
                    'send a message',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  Positioned(
                      top: 1,
                      right: 7,
                      child: Icon(
                        Icons.play_arrow_sharp,
                        color: Colors.white,
                      ))
                ]))
          ],
        ),
      ),
    );
  }
}
