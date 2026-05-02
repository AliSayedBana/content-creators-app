import 'package:flutter/material.dart';
import 'package:try1/select_profile.dart';

void main() {
  runApp( Start());
}
//

class Start extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(), // Pass the context to the widget that needs navigation
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            backgroundColor: const Color.fromRGBO(31, 29, 30, 1),
             body: Stack(
        children: [
          // Background image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/man.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

         
          Positioned(
            bottom: 90, 
            right: 40,
            left: 40, // Adjust position as needed
            child: 
                
                ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => profile()), // Navigate to ImagePage
    );
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF3A3767),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(45.0),
    ),
    padding: const EdgeInsets.only(
      left: 70, right: 70, top: 20, bottom: 20,
    ),
    minimumSize:  Size(290, 74), // Set specific width and height
    //maximumSize:  Size(250, 70), // (Optional) Set upper limits (if needed)
  ),
  // ... other properties
              child: const Text(
                'Get started',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          ),
        ],
      ),
       )   );
  }
}