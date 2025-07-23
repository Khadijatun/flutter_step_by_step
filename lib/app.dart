import 'package:flutter/material.dart';


//import 'home.dart';
import 'List_view.dart';
import 'widget_and_layout.dart';

class MyApp extends StatelessWidget{
  MyApp({super.key});


  @override
  Widget build(BuildContext context) {
   return  MaterialApp(

     title: 'Batch 11 flutter',
    // home:Home(),  //for widget_and_layout file

     home: ListV(),

   );
  }

}