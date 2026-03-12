import 'package:flutter/material.dart';
import 'package:untitled5/Services/auth/auth_service.dart';
import 'package:untitled5/Services/chat/chat_services.dart';
import 'package:untitled5/pages/user_tile.dart';

class BlokedUsersPages extends StatelessWidget {
  final ChatServices chatServices=ChatServices();
  final AuthService authSerivce=AuthService();
//show confirm unblock box
  void _showUnlockBox(BuildContext context, String userId){
    showDialog(context: context,
        builder: (context)=>AlertDialog(
          title: const Text("Unblock User"),
          content: const Text("Are you sure you want to unblock this user ?"),
          actions: [
            //cancel button
            TextButton(onPressed: ()=>Navigator.pop(context), child: const Text("Cancel")),
            //unblock
            TextButton(onPressed: (){
              chatServices.unBlockedUSer(userId);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User unbloked!")));

            },
                child: const Text("Unblock")),

          ],
        ));
  }
  @override
  Widget build(BuildContext context) {
    String userId=authSerivce.getCurrentUser()!.uid;
    return Scaffold(
      appBar: AppBar(
        title: Text("BLOKED USERS"),
        actions: [],
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(stream:
      chatServices.getBlokedUserStream(userId),
      builder: (context, snapshot){
        if(snapshot.hasError){
          return const Center(
            child: Text("Error loading.."),
          );
        }
        //loding
        if(snapshot.connectionState==ConnectionState.waiting){
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        final blokedUsers=snapshot.data??[];
        //no users
        if(blokedUsers.isEmpty){
          return const Center(
            child: Text("No bloked users"),
          );
        }
        return ListView.builder(
          itemCount: blokedUsers.length,
            itemBuilder: (context, index){
          final user=blokedUsers[index];
          return UserTile(text: user['email'], onTap: ()=>_showUnlockBox(context, user['uid']));

        });
      },
      ),

    );
  }
}
