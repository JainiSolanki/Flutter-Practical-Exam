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
  TextEditingController txt1 = TextEditingController();
  TextEditingController txt2 = TextEditingController();
  var ans = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mini Calculator"),
        backgroundColor: const Color.fromARGB(255, 34, 40, 192),
      ),
      body: Column(
        children: [
          const Text('Calculator', style: TextStyle(fontSize: 30)),
          TextField(controller: txt1),
          TextField(controller: txt2),
          ElevatedButton(
            onPressed: () {
              doSum();
            },
            child: Text("Addition"),
          ),
          ElevatedButton(
            onPressed: () {
              doSubtract();
            },
            child: Text("Subtract"),
          ),
          ElevatedButton(
            onPressed: () {
              domulti();
            },
            child: Text("Multiplication"),
          ),
          ElevatedButton(
            onPressed: () {
              dodiv();
            },
            child: Text("Division"),
          ),
        ],
      ),
    );
  }

  void doSum() {
    var a = txt1.text;
    var b = txt2.text;
    var c = int.parse(a) + int.parse(b);
    setState(() {
      ans = "Addition is $c";
    });
  }

  void doSubtract() {
    var a = txt1.text;
    var b = txt2.text;
    var c = int.parse(a) - int.parse(b);
    setState(() {
      ans = "Subtraction is $c";
    });
  }

  void domulti() {
    var a = txt1.text;
    var b = txt2.text;
    var c = int.parse(a) * int.parse(b);
    setState(() {
      ans = "Multiplication is $c";
    });
  }

  void dodiv() {
    var a = txt1.text;
    var b = txt2.text;
    var c = int.parse(a) / int.parse(b);
    setState(() {
      ans = "Division is $c";
    });
  }
}
