import 'package:flutter/material.dart';
import 'myNameState.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyName(),
    );
  }
}
class MyName extends StatefulWidget {
  const MyName({super.key});

  @override
  MyNameState createState() => MyNameState();
}

