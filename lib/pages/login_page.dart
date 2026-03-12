import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled5/Services/auth/auth_service.dart';
import 'package:untitled5/components/my_button.dart';
import 'package:untitled5/components/my_textfield.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passController=TextEditingController();
  final void Function()? onTap;
   LoginPage({super.key, required this.onTap});
   void login(BuildContext context)async{
     final authService=AuthService();
     try{
       await authService.signInWithEmailPassword(_emailController.text, _passController.text);
     }
     catch(e){
       showDialog(context:  context, builder:(context)=>AlertDialog(
         title: Text(e.toString()),
       ));
     }

   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          //logo
          Icon(Icons.message,
          size: 60,
            color: Theme.of(context).colorScheme.primary,
          ),



          //welcome back message
          Text("Welcome back, you're been missed",
          style: TextStyle(color: Theme.of(context).colorScheme.primary,
          fontSize: 16
          ),
          ),
          const SizedBox(height: 25,),
          MyTextfield(hintText: "Email",
          controller: _emailController,
          obscureText: false,
          ),
          //text
          const SizedBox(height: 10,),
          MyTextfield(hintText: "Pass word",obscureText: true,
          controller: _passController,
          ),


          //pw
          const SizedBox(height: 20,),

          //login button,
          MyButton(
            text: "Login",
            onTap:()=> login(context),
          ),
          //register now
          const SizedBox(height: 25,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Not a member?",
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text("Register now", style: TextStyle(

                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary)),
                )
              ],
            ),
          )

        ],
      ),
    );
  }
}
