
import 'package:flutter/material.dart';
import 'package:home_work_2/Home_work.dart';




//import 'home.dart';


class MyApp extends StatelessWidget{
  MyApp({super.key});


  @override
  Widget build(BuildContext context) {
   return  MaterialApp(

     title: 'Batch 11 flutter',
   debugShowCheckedModeBanner: false,

     home:Home(),

   );
  }

}