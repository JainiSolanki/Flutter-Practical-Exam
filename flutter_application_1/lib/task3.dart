import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List vegetables = [
    'onion',
    'potato',
    'tomato',
    'spinach',
    'capsicum',
    'cauliflower',
    'brinjal',
    'cucumber',
    'brocoli',
    'cabbage',
  ];
  List img_veg = [
    'assets/images/onion.jpg',
    'assets/images/potato.jpg',
    'assets/images/tomato.jpg',
    'assets/images/spinach.jpg',
    'assets/images/capsicum.jpg',
    'assets/images/cauliflower.jpg',
    'assets/images/brinjal.jpg',
    'assets/images/cucumber.jpg',
    'assets/images/brocoli.jpg',
    'assets/images/cabbage.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List of Vegetables"),
        backgroundColor: const Color.fromARGB(255, 21, 85, 94),
      ),
      body: Card(
        child: ListView.builder(
          //for horizontal, scroll direction = Axis.Horizontal
          itemCount: vegetables.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Image.asset(img_veg[index]),
              title: Text(vegetables[index]),
              trailing: Icon(Icons.add_to_photos_outlined),
            );
          },
        ),
      ),
    );
  }
}
