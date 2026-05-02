import 'package:flutter/material.dart';
import 'package:try1/image_generation.dart';
import 'package:try1/idea_generation.dart';

void main() {
  runApp(contents());
}

class contents extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     


      home: 
      
      MyHome(),
    );
  }
}

class MyHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        
        backgroundColor: const Color.fromRGBO(31, 29, 30, 1),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1f1d1d),
          leading: IconButton(
            iconSize: 20,
            color: const Color(0xFFffffff),
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1f1d1e),
                borderRadius: BorderRadiusDirectional.circular(10),
              ),
              width: 300.0,
              height: 70.0,
              constraints: const BoxConstraints.tightFor(
                width: 300.0,
                height: 70.0,
              ),
              padding: const EdgeInsets.all(5),
              child: const Column(
                children: [
                  Text(
                    'Content creator',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontFamily: 'Impact',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Divider(
              color: Color(0xFF1f1d1e),
              height: 1,
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => generationimage()),
                );
              },
              child: SizedBox(
                height: 190,
                width: 320,
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => generationimage()),
                    );
                  },
                  icon: Image.asset('images/Item.png'),
                  iconSize: 45.0,
                  color: Colors.white,
                ),
              ),
            ),
            
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => idea()),
                );
              },
              child: SizedBox(
                height: 190,
                width: 320,
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => idea()),
                    );
                  },
                  icon: Image.asset('images/Item (1).png'),
                  iconSize: 45.0,
                  color: Colors.white,
                ),
              ),
            ),
           const Divider(
              color: Color(0xFF1f1d1e),
              height: 5,) 
          ],
        ),
      
    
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
      
      )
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
    
  

