

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
   Home({super.key});
   final _formKey=GlobalKey<FormState>();
   TextEditingController phoneController=TextEditingController();
   TextEditingController passwordController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text("module8 class2"),

      ),
      body:
        SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
           crossAxisAlignment: CrossAxisAlignment.center,
          
            children: [
              Image.network(
          
                  height: 150,
            width: 250,
            "https://bcassetcdn.com/public/blog/wp-content/uploads/2023/01/23175156/Facebook-Logo-2005-1024x636.jpg",
              ),
              Image.asset('asset/youtube.png',
              height: 150,
                  width: 250,),
              Text("Login eith phone and password",
          
                style: TextStyle(
                  fontSize:25,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 30,),
                 Form(
                   key:_formKey,
                   child: Padding(
           padding:EdgeInsets.all(10),
           child: Column(
              children: [

                    Text("Phone Number",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.deepPurple,
                    ),
                    ),
                TextFormField(
                  controller: phoneController,
           decoration:InputDecoration(
             hintText: "phone number",
             border: OutlineInputBorder(
               borderRadius: BorderRadius.circular(10)
             ),
           ) ,
                  validator: (value){

             if(value==null||value.isEmpty){
               return "Please enter your Phone Number";
             }
             else if(value.length<11){
               return"please Enter Correct Phone Number";
             }
             else if(value.length>11){
               return"please Enter Correct Phone Number";
             }
             else{
               return null;
             }

                  },
                ),
                SizedBox(height: 15,),
                Text("Password",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.deepPurple,
                  ),
                ),
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration:InputDecoration(
                    hintText: "password",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)
                    ),
                  ) ,
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your Password";
      }
      else if (value.length < 6) {
        return "password must be at least 6 characters";
      }

      else {
        return null;
      }
    }
    ),

               SizedBox(height: 20,),
               SizedBox (

                   width: 300,
                   child: ElevatedButton(
                       onPressed: (){
                         if(_formKey.currentState!.validate()){
                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(content: Text("Login Success"))
                           );
                         }
                       }, child: Text('Login')))
                  ],
                ),
                 ),
              ),
            ],
          ),
        ),

    );
  }
}
