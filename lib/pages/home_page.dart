import 'package:flutter/material.dart';
import 'package:untitled5/Services/auth/auth_service.dart';
import 'package:untitled5/Services/chat/chat_services.dart';
import 'package:untitled5/components/my_drawer.dart';
import 'package:untitled5/pages/chat_page.dart';
import 'package:untitled5/pages/user_tile.dart';

class HomePage extends StatelessWidget {
  void logout(){
final _authService=AuthService();
_authService.signOut();
  }
   HomePage({super.key});
  final ChatServices _chatServices=ChatServices();
  final AuthService _authService=AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text("Home"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey,
      ),
      drawer: const MyDrawer(),
      body: _buildUserList(),
    );
  }
  Widget _buildUserList(){
    return StreamBuilder(stream: _chatServices.getUsersStreamExcludingBlocked(),
        builder: (context,snapshot){
      if(snapshot.hasError){
        return const Text("Error");
      }
      if(snapshot.connectionState==ConnectionState.waiting){
        return const Text("Loading ..");
      }
      return ListView(
        children: snapshot.data!.map<Widget>((userData)=>_buildUserListItem(userData, context)).toList(),
      );
        });
  }
  Widget _buildUserListItem(Map<String, dynamic> userData, BuildContext context){
    if(userData["email"]!=_authService.getCurrentUser()!.email){
      return UserTile(
          text: userData["email"],
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>
                ChatPage(
                  receiverEmail: userData["email"],
                  receiverID: userData["uid"],
                )));
          }
          );

    }
    else{
      return Container();
    }
  }
}
