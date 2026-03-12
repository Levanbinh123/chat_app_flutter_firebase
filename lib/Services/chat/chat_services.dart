import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled5/models/message.dart';

class ChatServices {
  final FirebaseFirestore _firestore=FirebaseFirestore.instance;
  final FirebaseAuth _auth=FirebaseAuth.instance;
  Stream<List<Map<String, dynamic>>>getUserStream(){
    return _firestore.collection("Users").snapshots().map((snapshot){
      return snapshot.docs.map((doc){
        final user=doc.data();
        return user;
      }).toList();
    });

  }
  Future<void> sendMessage(String receiverID, String message) async{
    final String currentUserID=_auth.currentUser!.uid;

    final String? currentUserEmail=_auth.currentUser!.email;
    final Timestamp timestamp=Timestamp.now();
    Message newMessage=new Message(senderEmail: currentUserEmail??"", senderID: currentUserID, timestamp: timestamp, message: message, receiverID: receiverID);
    List<String> ids=[currentUserID, receiverID];
    ids.sort();
    String chatRoomID=ids.join('_');
    await _firestore.collection('chat_rooms').doc(chatRoomID).collection("messages").add(newMessage.toMap());

  }
  Stream<QuerySnapshot> getMessages(String userID,ortherUserID){
    List<String> ids=[userID, ortherUserID];
    ids.sort();
    String chatRoomID=ids.join('_');
    return _firestore.collection("chat_rooms").doc(chatRoomID).collection("messages").orderBy("timestamp",descending: false).snapshots();
  }

  //get all users streamblocked users
  Stream<List<Map<String, dynamic>>> getUsersStreamExcludingBlocked(){
    final currentUser=_auth.currentUser;
    return _firestore.collection('Users').doc(currentUser!.uid).collection('BlockedUsers').snapshots()
        .asyncMap((snapshot)async{
          //get bloked user ids
          final blockedUserIds=snapshot.docs.map((doc)=>doc.id).toList();
          //get all users
          final usersSnapshot=await _firestore.collection('Users').get();
          //return as stream list
        return usersSnapshot.docs.where((doc)=>doc.data()
        ['email']!=currentUser.email && !blockedUserIds.contains(doc.id))
            .map((doc)=>doc.data()).toList();
    });
  }


  //reportuser
Future<void> reportUser(String messageId, String userId) async{
    final currentUser=_auth.currentUser;
    final report={
      'reportedBy':currentUser!.uid,
      'messageId':messageId,
      'messageOwnerId':userId,
      'timestamp':FieldValue.serverTimestamp()
    };
    await _firestore.collection('Reports').add(report);

}
  //block user
  Future<void> blockUser(String userId)async{
    final currentUser=_auth.currentUser;
    await _firestore.collection('Users').
    doc(currentUser!.uid).
    collection("BlockedUsers").
    doc(userId).
    set({});
  }


  //unbloc user
Future<void> unBlockedUSer(String blockedUserId)async{
    final currentUser=_auth.currentUser;
    await _firestore.collection('Users').
  doc(currentUser!.uid).
  collection('BlockedUsers').
  doc(blockedUserId)
    .delete();
}



  //get blocked use
  Stream<List<Map<String, dynamic>>> getBlokedUserStream(String userId){
    return _firestore.collection('Users').
    doc(userId).
    collection('BlockedUsers').
    snapshots().
    asyncMap((snapshot)
    async{
      final blockedUserIds=snapshot.docs.map((doc)=>doc.id).toList();
      final userDocs=await Future.wait(
        blockedUserIds.map((id)=>_firestore.collection('Users').doc(id).get()),
      );
      //return as a list
      return userDocs.map((doc)=>doc.data() as Map<String, dynamic>).toList();
    });
  }
}