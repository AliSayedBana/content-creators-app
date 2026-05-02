import 'package:flutter/material.dart';

void main() {
  runApp(const idea());
}

class idea extends StatelessWidget {
  const idea({super.key});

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
              
              Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1f1d1d),
                    borderRadius: BorderRadiusDirectional.circular(10),
                  ),
                  width: 380.0,
                  height: 90.0,
                  constraints: const BoxConstraints.tightFor(
                    width: 380.0,
                    height: 90.0,
                  ),
                  padding: const EdgeInsets.all(1),
                  child: const Column(children: [
                    Text(
                      'idea generation',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ])
                  //alignment: Alignment.center,
                 ),
            
            Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(45.0),
                ),
                width: 260.0,
                height: 70.0,
                constraints: const BoxConstraints.tightFor(
                  width: 260.0,
                  height: 70.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
                
                  ),
            
            Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(45.0),
                ),
                width: 260.0,
                height: 70.0,
                constraints: const BoxConstraints.tightFor(
                  width: 260.0,
                  height: 70.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
                ),
                Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(45.0),
                ),
                width: 260.0,
                height: 70.0,
                constraints: const BoxConstraints.tightFor(
                  width: 260.0,
                  height: 70.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
                ),
                Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF272525),
                  borderRadius: BorderRadiusDirectional.circular(45.0),
                ),
                width: 260.0,
                height: 70.0,
                constraints: const BoxConstraints.tightFor(
                  width: 260.0,
                  height: 70.0,
                ),
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20),
                ),
            Container(
              decoration: BoxDecoration(
               
                
                color: const Color(0xFF272525),
                borderRadius: BorderRadiusDirectional.circular(45.0),
              ),
              width: 260.0,
              height: 70.0,
              constraints: const BoxConstraints.tightFor(
                width: 260.0,
                height: 70.0,
              ),
              padding: const EdgeInsets.only(
                  left: 70, right: 70, top: 20, bottom: 20),
              
            ),
          SizedBox(height: 34),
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
              padding:  EdgeInsets.only(
                  left: 20, right: 20, top: 17, bottom: 17),
                 
                    child: Stack(
                      children: [
                    
                    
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
                        child: Icon(Icons.play_arrow_sharp ,color: Colors.white,))
                      ])
                  )
              
            
            
            
          ],
        ),
      ),
    );
  }
}

