import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:try1/content_creator.dart';

void main() {
  runApp(const profile());
}

class profile extends StatelessWidget {
  const profile({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHome(),
      // Pass the context to the widget that needs navigation
    );
  }
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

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
              color: const Color(0xFFffffff),
              icon: const Icon(Icons.keyboard_arrow_left),
              onPressed: () => Navigator.pop(context),
            )),
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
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
                  'Select Profile',
                  style: TextStyle(
                      color: Colors.white, fontSize: 30, fontFamily: 'Impact'),
                  textAlign: TextAlign.center,
                ),
              ])),
          Column(
            children: [
              Stack(
                children: [
                  // Wrap the entire Stack in a TextButton:
                  TextButton(
                    onPressed: () {
                      // Navigate to the desired page (same function as before)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                contents()), // Replace with your page
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'images/content.jpg',
                        width: 300.0,
                        height: 170.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12, // Adjust position as needed
                    left: 13,
                    child: TextButton(
                      // Note: Use TextButton here too
                      onPressed: () {
                        // Navigate to a different page if needed (optional)
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  contents()), // Replace with your page
                        );
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                          const Color(0xFF3A3767).withOpacity(
                              0.90), // Lighter and transparent color
                        ),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius:
                                BorderRadiusDirectional.circular(25.0),
                          ),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        child: Center(
                          child: Text(
                            'Content creator',
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

// Code for MySecondPage (assuming you have a separate page)

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1f1d1e),
                  borderRadius: BorderRadiusDirectional.circular(10),
                ),
                width: 330.0,
                height: 50.0,
                padding: const EdgeInsets.only(right: 160),
                child: const Column(
                  children: [
                    Text(
                      'Chatbot, visual feed',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
              ),
            ],
          ),
          TextButton(
              onPressed: () {
                // Navigate to the desired page
                Navigator.push(
                  context, // Make sure to pass the context
                  MaterialPageRoute(
                      builder: (context) =>
                          contents()), // Replace with your page
                );
              },
              child: Column(
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'images/vid.jpg',
                          width: 300.0,
                          height: 170.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 3, // Adjust position as needed
                        left: 4,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF3A3767).withOpacity(0.90),
                            borderRadius: BorderRadiusDirectional.circular(25),
                          ),
                           // Adjusted height
                          padding:  EdgeInsets.only(
                              right: 32, left: 32, top: 11, bottom: 11), // Added padding
                          child: const Center(
                            child: Text(
                              'Video Editor',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 15),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1f1d1e),
                      borderRadius: BorderRadiusDirectional.circular(10),
                    ),
                    width: 360.0,
                    height: 70.0,
                    padding: const EdgeInsets.only(left: 8),
                    child: const Column(children: [
                      Text(
                        'Music generation, Text to speech, Speech to text',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                        textAlign: TextAlign.start,
                      ),
                    ]),
                  ),
                ],
              )),
          const Spacer(
            flex: 2,
          ),
        ]),
       
        bottomNavigationBar: Container(
          color:
              const Color(0xFF1f1d1e), // Optional background color for the bar
          padding: const EdgeInsets.symmetric(
              horizontal: 6.0), // Add some horizontal padding
        
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconTheme(
                data: const IconThemeData(
                    color: Colors.white), // Set the icon color here
                child: _buildNavigationItem(Icons.home, 'Home'),
              ),
              IconTheme(
                data: const IconThemeData(
                    color: Colors.white), // Set the icon color here
                child: _buildNavigationItem(Icons.edit_sharp, 'Editor'),
              ),
              IconTheme(
                  data: const IconThemeData(
                      color: Colors.white), // Set the icon color here
                  child: _buildNavigationItem(Icons.movie_creation, 'Creator')),
              IconTheme(
                data: const IconThemeData(
                    color: Colors.white), // Set the icon color here
                child: _buildNavigationItem(Icons.settings, 'Settings'),
              ),
              
            ],
          ),
          
        ), 
      ),
      
    );
  }
  

  Widget _buildNavigationItem(IconData iconData, String name) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Restrict size to content
      children: [
        IconButton(
          icon: Icon(iconData),
          onPressed: () {
            // Define action for the button
          },
        ),
        Text(
          name,
          style: const TextStyle(
              fontSize: 10.0, color: Colors.white), // Adjust text size
        ),
      ],
    
    );
  } 
}
