import 'package:flutter/material.dart';
import 'package:secon_api/Views/Api_1.dart';
import 'package:secon_api/Views/FactoryApi.dart';
import 'package:secon_api/Views/ModelApi_2.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Factoryapi(),
      debugShowCheckedModeBanner: false,
    );
  }
}
