import 'package:flutter/material.dart';
import 'package:try1/regenerate.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// Import the ImagePage

void main() {
  runApp(const generationimage());
}

class generationimage extends StatelessWidget {
  const generationimage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(), // Set HomePage as the initial route
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _textController = TextEditingController();
  String _imageData = '';

  Future<void> _generateImage() async {
    final String text = _textController.text;

    try {
      final response = await http.get(
        Uri.parse(
            'http://192.168.8.7:5000'), // Replace with the actual endpoint
        // ...
      );

      if (response.statusCode == 200) {
        final decodedResponse = jsonDecode(response.body);
        setState(() {
          _imageData = decodedResponse['image_data'];
        });
      } else {
        // Handle error
        print('Failed to generate image. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exception
      print('Error during request: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(31, 29, 30, 1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1f1d1d),
        leading: IconButton(
          iconSize: 29,
          color: const Color(0xFFFFFFFF),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1f1d1d),
              borderRadius: BorderRadius.circular(10),
            ),
            width: 380.0,
            height: 70.0,
            constraints: const BoxConstraints.tightFor(
              width: 380.0,
              height: 70.0,
            ),
            padding: const EdgeInsets.all(2),
            child: const Column(
              children: [
                Text(
                  'image generation',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(
            
            height: 20,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Color(0xFF3A3767),
                width: 3.0,
              ),
              color: const Color(0xFF111516),
              borderRadius: BorderRadius.circular(30.0),
            ),
            width: 300.0,
            height: 200.0,
            constraints: const BoxConstraints.tightFor(
              width: 300.0,
              height: 200.0,
            ),
            padding: const EdgeInsets.only(right: 80, top: 6),
            child: Column(children: [
              TextField(
                controller: _textController,
                decoration: const InputDecoration(labelText: 'Enter Text'),
              ),
              // SizedBox(height: 16.0),

             
            ]),
          ),
          const Divider(
            color: Color(0xFF1f1d1e),
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1f1d1e),
                  borderRadius: BorderRadius.circular(10),
                ),
                width: 160.0,
                height: 23.0,
                constraints: const BoxConstraints.tightFor(
                  width: 160.0,
                  height: 23.0,
                ),
                padding: const EdgeInsets.only(right: 70),
                child: const Column(
                  children: [
                    Text(
                      'Model',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1f1d1e),
                  borderRadius: BorderRadius.circular(10),
                ),
                width: 260.0,
                height: 24.0,
                constraints: const BoxConstraints.tightFor(
                  width: 160.0,
                  height: 24.0,
                ),
                padding: const EdgeInsets.only(right: 70),
                child: const Column(
                  children: [
                    Text(
                      'Style',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  decoration: BoxDecoration(
                    
                    color: const Color(0xFF3A3767),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  padding: const EdgeInsets.only(
                      right: 60, left: 60, top: 15, bottom: 15),
                  child: const Column(
                    children: [
                      Text(
                        ' ',
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                      
                    ],
                  ),
                ),
                const SizedBox(width: 20), // Optional spacing
                Container(
                  decoration: BoxDecoration(
                    
                    color: const Color(0xFF3A3767),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  padding: const EdgeInsets.only(
                      right: 60, left: 60, top: 15, bottom: 15),
                  child: const Column(
                    children: [
                      Text(
                        ' ',
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            color: Color(0xFF1f1d1e),
            height: 46,
          ),
          ElevatedButton(
  onPressed: () async {
    // Call the function to generate the image and store the data in _imageData
    await _generateImage();

    // Navigate to the ImagePage if image data is available
    if (_imageData.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ImagePage(imageData: _imageData), // Pass image data
        ),
      );
    }
  },
  style: ButtonStyle(
     shape: MaterialStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),),),
    backgroundColor: MaterialStateProperty.all<Color>(const Color(0xFF3A3767)),
    
    // Set the desired minimum and maximum width for the button
    minimumSize: MaterialStateProperty.all<Size>(Size(300.0, 60.0)), // Adjust width and height as needed
    maximumSize: MaterialStateProperty.all<Size>(Size(double.infinity, 90.0)),
     // Adapt for full width
  ),
  


  child: const Text(
    'Generate',
    style: TextStyle(color: Colors.white, fontSize: 20),
  ),
),

          const Spacer(
            flex: 5,
          )
        ],
      ),
    );
  }
}
