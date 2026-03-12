import 'package:flutter/material.dart';
import 'package:untitled5/Services/auth/auth_service.dart';

import 'package:untitled5/pages/setting_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});
void logout(){
  final _auth= AuthService();
  _auth.signOut();
}
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        children: [
          DrawerHeader(child: Center(child: Icon(Icons.message,color: Theme.of(context).colorScheme.primary,
          size: 40,

          ),)),
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: ListTile(
              title: Text("H O M E"),
              leading: Icon(Icons.home),
              onTap: (){
                Navigator.pop(context);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: ListTile(
              title: Text("S E T T I N G S"),
              leading: Icon(Icons.home),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>SettingPage()));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: ListTile(
              title: Text("L O G O U T"),
              leading: Icon(Icons.home),
              onTap: logout,
            ),
          )
        ],
      ),
    );
  }
}
