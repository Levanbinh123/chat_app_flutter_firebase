import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled5/pages/bloked_users_pages.dart';
import 'package:untitled5/themes/theme_provider.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(12)
            ),
            margin: const EdgeInsets.all(25),
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                //dark mode
                Text("Dark Mode"),

                CupertinoSwitch(
                    value: Provider.of<ThemeProvider>(context, listen: false).isDarkMode,
                    onChanged: (value)=>Provider.of<ThemeProvider>(context, listen: false).toggleTheme()
                )
              ],
            ),
          ),
///block user
          Container(
            decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(12)
            ),
            margin: const EdgeInsets.all(25),
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                //dark mode
                Text("Bloked Users"),

               IconButton(onPressed: ()=>Navigator.push(context,
                   MaterialPageRoute(builder: (context)=>BlokedUsersPages())),
                   icon: Icon(Icons.arrow_forward_rounded,color: Theme.of(context).colorScheme.primary,))
              ],
            ),
          ),
        ],
      )
    );
  }
}
