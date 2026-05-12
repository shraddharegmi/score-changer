import 'package:flutter/material.dart';

void main() {
  runApp(ScoreApp()); // giving name scoreapp or materialapp or my name
}

class ScoreApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Score App",
      home: ScoreHome(),
    );
  }
}

// type stf/stl and press tab
class ScoreHome extends StatefulWidget {
  @override
  _ScoreHomeState createState() => _ScoreHomeState();
}

class _ScoreHomeState extends State<ScoreHome> {
  int number = 0;
  void increaseNumber() {
    setState(() {
      // show valuechannge in screen
      number++;
    });
  }

  void decreaseNumber() {
    setState(() {
      // show valuechannge in screen
      number--;
    });
  }

  void resetNumber() {
    setState(() {
      // show valuechannge in screen
      number = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 147, 195, 234),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 229, 160, 183),
        title: Text(
          "Score Changer",
          style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.restore_outlined),
        onPressed: resetNumber,
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Center(
            child: Text(
              "Score is ",
              style: TextStyle(
                color: const Color.fromARGB(255, 0, 0, 0),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Text(
              number.toString(),
              style: TextStyle(
                color: const Color.fromARGB(255, 0, 0, 0),
                fontSize: 120,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: increaseNumber,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  "increase",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
                ),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: decreaseNumber,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  "decrease",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
} // ScoreHome return scaffold
