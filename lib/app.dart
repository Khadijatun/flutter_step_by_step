import 'package:flutter/material.dart';

//import 'Exercise.dart';
import 'Theme_and_Customization.dart';
//import 'package:progress_indicators_and_icons/progess_indicators_icons.dart';

//import 'module8_stack.dart';


//import 'home.dart';


class MyApp extends StatelessWidget{
  MyApp({super.key});


  @override
  Widget build(BuildContext context) {
   return  MaterialApp(

     title: 'Batch 11 flutter',
      home:Home(),
     //home: Exercise(),

      //home: module8_stack()

   );
  }

}