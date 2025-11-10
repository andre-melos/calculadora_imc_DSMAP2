import 'package:calculo_imc/home_page.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Seu Corpo',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Seu Corpo'),
        ),
        body: HomePage(),
      ),
    );
  }
}