
import 'main.dart';
import 'package:flutter/material.dart';
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.green ,
        title: Text("Grid View",style:
          TextStyle(
            color: Colors.white
          ),),
      ),
     /* body: GridView.count(
          crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: //[
          List.generate(10, (index){
            return Card(
              elevation: 20,
              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(35)
              ),
              color: Colors.red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone_android,color: Colors.white,),
                  SizedBox(height: 5,),
                  Text("Cash Out",style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                  ),)
                ],
              ),
            );
          }

          ),







        *//* Container(
            color: Colors.deepOrange,
            height: 200,
            width: 200,

          ),
          Container(
            color: Colors.purple,
            height: 200,
            width: 200,

          ),
          Container(
            color: Colors.green,
            height: 200,
            width: 200,

          ),
          Container(
            color: Colors.blue,
            height: 200,
            width: 200,

          )*//*


        //],
      ),*/
      
      
      
      
      
      
      body:  GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: 70,
          itemBuilder: (context,index){
           return Card(
              elevation: 20,
              shape: RoundedRectangleBorder(

                  borderRadius: BorderRadius.circular(35)
              ),
              color: Colors.red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone_android,color: Colors.white,),
                  SizedBox(height: 5,),
                  Text(index.toString(),
                    style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                  ),)
                ],
              ),
            );
          }


        ),

    );
  }
}
