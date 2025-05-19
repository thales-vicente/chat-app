import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService{

  // TODO get instance of firestore
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // TODO get user stream
  Stream<List<Map<String, dynamic>>> getUsersStream(){
    return _firestore.collection("Users").snapshots().map((snapshot){
      return snapshot.docs.map((doc){
        // TODO go through each individual user
        final user = doc.data();

        // TODO return user
        return user;
      }).toList();
    });
  }

  // TODO send message

  // TODO get messages
}