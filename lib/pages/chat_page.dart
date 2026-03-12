import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled5/Services/auth/auth_service.dart';
import 'package:untitled5/Services/chat/chat_services.dart';
import 'package:untitled5/components/my_textfield.dart';
import 'package:untitled5/pages/chat_bubble.dart';

class ChatPage extends StatefulWidget {
  final String receiverID;
 final String receiverEmail;
 ChatPage({super.key, required this.receiverEmail, required this.receiverID});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
final TextEditingController _messaageController=TextEditingController();

final ChatServices _chatServices=ChatServices();

final AuthService _authService=AuthService();
FocusNode myFocusNode=FocusNode();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    myFocusNode.addListener((){
      if(myFocusNode.hasFocus){
        Future.delayed(const Duration(microseconds: 500),()=>scrollDown(),);
      }
    });
    Future.delayed(const Duration(microseconds: 500),
        ()=>scrollDown(),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myFocusNode.dispose();
    _messaageController.dispose();
  }
  final ScrollController _scrollController=ScrollController();
void scrollDown(){
  _scrollController.animateTo(_scrollController.position.maxScrollExtent,
      duration: Duration(seconds: 1),
      curve: Curves.fastOutSlowIn);
}

void sendMessage()async{
  if(_messaageController.text.isNotEmpty){
    await _chatServices.sendMessage(widget.receiverID, _messaageController.text);
    //clear
    _messaageController.clear();
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(widget.receiverEmail),
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.grey,
      elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
              child: _buildMessageList()),
          _buildUserInput()
        ],
      ),
    );
  }

  Widget _buildMessageList(){
  String senderID=_authService.getCurrentUser()!.uid;
  return StreamBuilder(stream: _chatServices.getMessages(widget.receiverID, senderID),
      builder: (context, snapshot){
    if(snapshot.hasError){
      return Text("Error");
    }
    if(snapshot.connectionState==ConnectionState.waiting){
      return const Text("Loading...");
    }
    return ListView.builder(
      controller:_scrollController,
      itemCount: snapshot.data!.docs.length,
      itemBuilder: (context, index) {
        return _buildMesageItem(snapshot.data!.docs[index]);
      },
    );
      });
  }

  Widget _buildMesageItem(DocumentSnapshot doc){
  Map<String, dynamic> data=doc.data() as Map<String,dynamic>;
  bool isCurrentUser=data['senderID']==_authService.getCurrentUser()!.uid;
  var aligment=isCurrentUser? Alignment.centerRight:Alignment.centerLeft;

  return Container(
    alignment: aligment,
    child: Column(
      crossAxisAlignment: isCurrentUser? CrossAxisAlignment.end:CrossAxisAlignment.start,
      children: [
        ChatBubble(message: data["message"], isCurrentUser: isCurrentUser,
        userId: data["senderID"],
      messageId: doc.id,
        )
      ],
    ),

  );
  }

  //build message input
Widget _buildUserInput(){
  return Row(
    children: [
      Expanded(child:
      MyTextfield(
        focusNode: myFocusNode,
          hintText: "Type a message",
          obscureText:false,
          controller: _messaageController)),
      Container(
        decoration: BoxDecoration(color: Colors.green,
        shape: BoxShape.circle
        ),
          margin: EdgeInsets.only(right: 25),
          child: IconButton(
              onPressed: sendMessage,
              icon: Icon(Icons.arrow_upward,color: Colors.white,))),
    ],
  );
}
}
