import 'package:flutter/material.dart';
import 'package:new_app/pages/home_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  //init the hive database
  await Hive.initFlutter();

  // Open a Box
  var box = await Hive.openBox('Box');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      // set theme color
      theme: ThemeData(primarySwatch: Colors.pink),
    );
  }
}
