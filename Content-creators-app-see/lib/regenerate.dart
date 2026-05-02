import 'package:flutter/material.dart';

class ImagePage extends StatelessWidget {
  const ImagePage({super.key, required String imageData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(31, 29, 30, 1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1f1d1d),
        leading: IconButton(
          iconSize: 29,
          color: const Color(0xFF7d2775),
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white,
                width: 3.0,
              ),
              color: const Color(0xFF111516),
              borderRadius: BorderRadiusDirectional.circular(20.0),
            ),
            width: 300.0,
            height: 300.0,
            constraints: const BoxConstraints.tightFor(
              width: 300.0,
              height: 300.0,
            ),
            padding: const EdgeInsets.only(right: 80, top: 6),
          ),
          const Divider(
            color: Color(0xFF1f1d1e),
            height: 46,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white,
                width: 2.5,
              ),
              color: const Color(0xFF1f1d1d),
              borderRadius: BorderRadiusDirectional.circular(30.0),
            ),
            width: 300.0,
            height: 200.0,
            constraints: const BoxConstraints.tightFor(
              width: 300.0,
              height: 200.0,
            ),
            padding: const EdgeInsets.only(right: 80, top: 6),
          ),
          const Divider(
            color: Color(0xFF1f1d1e),
            height: 46,
          ),
          ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ImagePage(imageData: '',)), // Navigate to ImagePage
    );
  },
  style: ButtonStyle(
     shape: MaterialStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),),),
    backgroundColor: MaterialStateProperty.all<Color>(const Color(0xFF3A3767)),
    
    // Set the desired minimum and maximum width for the button
    minimumSize: MaterialStateProperty.all<Size>(Size(300.0, 60.0)), // Adjust width and height as needed
    maximumSize: MaterialStateProperty.all<Size>(Size(double.infinity, 90.0)),
   
  ),
  child: const Text(
    'Regenerate',
    style: TextStyle(color: Colors.white, fontSize: 20),
  ),
),

        ],
      ),
    );
  }
}
