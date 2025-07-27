


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Size sreenSize=MediaQuery.of(context).size;


    void showAlertDilaogue(){
      showDialog(context: context,
          barrierDismissible: false,
          builder: (context)=>AlertDialog(

        title: Text("This is title"),
        content: Text("Are You Sure?..."),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("Cencel")),
          ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("Submit"))
        ],
      )
      
      );
    
    }

    void showAlertDilaoguewithIcon(){
      showDialog(context: context,
          barrierDismissible: false,
          builder: (context)=>AlertDialog(
        title: Text("Installation block"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              Icon(Icons.warning,color: Colors.red,size: 40,),
              SizedBox(width: 5,),
              Text("Warning"),
            ],),
            SizedBox(height: 10,),
            Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            style: TextStyle(
              color: Colors.grey,
            ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("ok"))
        ],
      ));
    }

    void showSimpleDialog(){
      showDialog(context: context, builder: (context)=>SimpleDialog(
        title: Text("Simple Dialog"),
        children: [
          SimpleDialogOption(
          child: Text("Option 1"),

          ),
      SimpleDialogOption(
      child: Text("Option 1"),
      ),

          SimpleDialogOption(
            child: TextField(),
          ),
        ],
      ));
    }


    void  showBottomShhetAlert(){
      showModalBottomSheet(context: context, builder:(context)=>Container(
       child: Column(
         mainAxisSize: MainAxisSize.min,
         children: [
           Text("Choose Option",style: TextStyle(
               fontSize: 18,

           ),),
           ListTile(
             title: Text("option_1"),
             onTap: (){},
           ),
           ListTile(
             title: Text("option_2"),
             onLongPress: (){},
           ),
           ListTile(
             title: Text("option_3"),
             onTap: (){},
           ),
SizedBox(
  width: 300,
child: ElevatedButton(onPressed: (){
  Navigator.pop(context);
}, child: Text("Submit"),),
),
         ],
       ), 
      ) );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Alert"),
        backgroundColor: Colors.deepPurple,
      ),
      
      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(

              color: Colors.green,
              width: 300,
              height: 200,
            ),
            SizedBox(height: 10,),
            Container(

              color: Colors.deepOrange,
              width: sreenSize.width*0.5,
              height: sreenSize.height*0.3,
            ),
            Text("This is Text",
            style: TextStyle(
              fontSize: sreenSize.width>600?32:18
            ),
            ),

            ElevatedButton(onPressed: (){
              showAlertDilaogue();
              //showAlertDilaoguewithIcon();
            }, child: Text("Alert Dialog")),

            ElevatedButton(onPressed: (){
              showAlertDilaoguewithIcon();
            }, child: Text("Alert Dialog with Icon")),

            ElevatedButton(onPressed: (){
              showSimpleDialog();
            }, child: Text("Simple Dialog")),

            ElevatedButton(onPressed: (){
              showBottomShhetAlert();
            }, child: Text("Bottom Sheet")),


          ],
        ),
      ),

    );
  }
}
