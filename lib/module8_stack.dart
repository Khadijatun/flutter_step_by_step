import 'package:flutter/material.dart';

class module8_stack extends StatelessWidget {
  const module8_stack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stack"),


      ),
          body:SingleChildScrollView(
            child: Column(
                    children: [
            Stack(
              children: [
                Container(
                  color: Colors.red,
                  height: 200,
                  width: 200,
                ),
                Positioned(
            
                  bottom: 70,
                  left: 70,
                  right:0,
                  child: Container(
                    color: Colors.green,
                    height: 200,
                    width: 200,
                  ),
                ),
                Positioned(
            
                 top: 100,
                  left: 0,
                  right:80,
                  child: Container(
                    color: Colors.purple,
                    height: 200,
                    width: 200,
                  ),
                ),
            
              ],
            ),
            SizedBox(height: 20,),
            Stack(
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage("https://images.unsplash.com/photo-1582769923195-c6e60dc1d8dc?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                ),
                Positioned(
                  bottom: 15,
                  right: 5,
                  child: Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,width: 3
                      )
            
            
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 20,),
            Stack(
              children: [
                Container(
                  height: 5,
                  width: double.infinity,color: Colors.grey,
                ),
                AnimatedContainer(duration: Duration(seconds: 10),
                height: 5,
                  width: 200,
                  color: Colors.blue,
            
                )
              ],
            ),
            SizedBox(height: 20,),
            Stack(
              children: [
                Image.network("https://cdn.daily-sun.com/public/news_images/2020/01/29/Bandarban.jpg"),
                Positioned(
                  bottom: 15,
                  right: 5,
                  child: Text("Bangladesh",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                  ),
                  ),
                )
              ],
            )
                  ],
                ),
          ) ,
    );
  }
}
