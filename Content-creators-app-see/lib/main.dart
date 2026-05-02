import 'package:flutter/material.dart';
import 'package:try1/Get_started.dart';

void main() {
  runApp(const Home());
}

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(), // Set HomePage as the initial route
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TextEditingController _textController;
  String dynamicText = 'What do you want to create?';

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFF131619),
      
      
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('images/Rectangle 1 (1).png'),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Navigate to the target page using Navigator or your preferred navigation library
                Navigator.push(
                  context, // Assuming you have the context available
                  MaterialPageRoute(builder: (context) => Start()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3A3767),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(45.0)),
                padding: const EdgeInsets.only(
                    left: 50, right: 50, top: 20, bottom: 20),
              ),
              child: const Text(
                'Login & Subscribe',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, // Assuming you have the context available
                  MaterialPageRoute(builder: (context) => Start()),
                );
                // Implement your desired action here (e.g., update data, trigger animation)
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF131619), // Background color
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(45.0)), // Border radius
                side: const BorderSide(
                    color: Color(0xFF3A3767), width: 4.0), // Border
                padding: const EdgeInsets.only(
                    left: 70, right: 70, top: 20, bottom: 20), // Padding
              ),
              child: const Text(
                'Try as guest',
                style: TextStyle(color: Colors.white), // Text color and styling
                textAlign: TextAlign.center, // Text alignment
              ),
            ),
            const Spacer(),
            Image.asset('images/Rectangle 3 (1).png'),
          ],
        ),
      
    );
  }
}
