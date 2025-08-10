import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Column and Row Layout',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.grey,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Row 1
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildContainer('1', Colors.red),
                  buildContainer('2', Colors.green),
                  buildContainer('3', Colors.blue),
                ],
              ),
              const SizedBox(height: 20),

              // Large Container
              Container(
                height: 100,
                width: double.infinity,
                alignment: Alignment.center,
                color: Colors.orange,
                child: const Text(
                  'Large Container',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),

              // Row 2
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildContainer('Left', Colors.purple),
                  buildContainer('Right', Colors.teal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable container widget
  Widget buildContainer(String text, Color color) {
    return Container(
      height: 60,
      width: 60,
      alignment: Alignment.center,
      color: color,
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}