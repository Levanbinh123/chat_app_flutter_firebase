import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled5/Services/chat/chat_services.dart';

class  ChatBubble extends StatelessWidget {
 final String message;
  final bool isCurrentUser;
  final String userId;
  final String messageId;
  const  ChatBubble({super.key, required this.message, required this.isCurrentUser
  ,required this.userId, required this.messageId
  });
  //show options
  void _showOptions(BuildContext context, String messageId, String userId){
    showModalBottomSheet(context: context,
        builder: (context){
      return SafeArea(child: Wrap(
        children: [
          //reposrt button
          ListTile(
            leading: const Icon(Icons.flag),
            title: const Text("Report"),
            onTap: (){
              Navigator.pop(context);
              _reportMessage(context, messageId, userId);
            },
          ),
          //block user button
          ListTile(
            leading: const Icon(Icons.block),
            title: const Text("Block User"),
            onTap: (){
              _blockUser(context, userId);
            },
          ),



          ///cancel button
          ListTile(
            leading: const Icon(Icons.cancel),
            title: const Text("Cancel"),
            onTap: ()=>Navigator.pop(context),
          ),
        ],
      ));
        });
  }
void _reportMessage(BuildContext context, String messageId, String userId){
    showDialog(context: context,
        builder: (context)=>AlertDialog(
          title: const Text("Report Message"),
          content: const Text("Are you sure you want to report this message?"),
          actions: [
            //cancel button
            TextButton(onPressed: ()=>Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
                onPressed: (){
                  ChatServices().reportUser(messageId, userId);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Message Reported")));
                },
                child: const Text("Report"))
          ],
        ));
}
 //report
 void _blockUser(BuildContext context, String userId){
    showDialog(context: context,
        builder:(context)=>AlertDialog(
          title: const Text("Block User"),
          content: const Text("Are you sure you want to block this User?"),
          actions: [
            //cancel button
            TextButton(onPressed: ()=>Navigator.pop(context)
                , child: const Text("Cancel")),
            //block button
            TextButton(onPressed: (){
              ChatServices().blockUser(userId);
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User Blocked!")));
            }, child: const Text("Block"))
          ],
        ));
 }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: (){
        if(!isCurrentUser){
          _showOptions(context, messageId, userId);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isCurrentUser?Colors.green:Colors.grey.shade500,
          borderRadius: BorderRadius.circular(12)
        ),
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(vertical: 5,  horizontal: 25),
        child: Text(message, style: TextStyle(color: Colors.white),),
      ),
    );
  }
}
