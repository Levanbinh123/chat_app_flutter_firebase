import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled5/Services/auth/auth_service.dart';
import 'package:untitled5/components/my_button.dart';
import 'package:untitled5/components/my_textfield.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passController=TextEditingController();
  final TextEditingController _confirmPassController=TextEditingController();
  void Function()? onTap;
  RegisterPage ({super.key, required this.onTap});
  void register(BuildContext context){
    final _auth=AuthService();
    if(_passController.text==_confirmPassController.text){
      try{
        _auth.signUpWithEmailPassword(_emailController.text, _passController.text);
      }
      catch(e){
        showDialog(context: context, builder:(context) =>
          AlertDialog(
            title: Text(e.toString()),
          )
        );
      }
    }
    else{
      showDialog(context: context,
          builder: (context)=>const AlertDialog(
            title: Text("Passwords don't match"),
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
          Text("Let's create an account for you",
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
          const SizedBox(height: 10,),
          MyTextfield(hintText: "confirm password",obscureText: true,
            controller: _confirmPassController,
          ),


          //pw
          const SizedBox(height: 20,),

          //login button,
          MyButton(
            text: "Register",
            onTap: ()=>register,
          ),


          //register now
          const SizedBox(height: 25,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account?",
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
              GestureDetector(
                onTap: onTap,
                child: Text("Login now", style: TextStyle(

                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary)),
              )
            ],
          )

        ],
      ),
    );
  }
}
