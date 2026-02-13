import 'package:flutter/material.dart';
import 'package:flutterappstore/viewmodel/cartviewmodel.dart';
import 'package:flutterappstore/viewmodel/productviewmodel.dart';
import 'package:flutterappstore/views/bottomnavigation.dart';
import 'package:flutterappstore/views/productlistpage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => ProductViewModel()),
      ChangeNotifierProvider(create: (_) => CartViewModel()),

    ],
    child: MyApp(),
  ));}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Collection Accordion',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:  Bottomnavigation(),
    );
  }
}

