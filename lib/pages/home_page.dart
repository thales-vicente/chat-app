import 'package:chat_app/components/my_drawer.dart';
import 'package:chat_app/services/auth/auth_service.dart';
import 'package:chat_app/services/chat/chat_services.dart';
import 'package:flutter/material.dart';

import '../components/user_title.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key});

  // TODO chat & auth service
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home"),
      ),
      drawer: const MyDrawer(),
      body: _buildUserList(),
    );
  }

  // TODO build a list of users except for the current logged in user
  Widget _buildUserList(){
    return StreamBuilder(stream: _chatService.getUsersStream(), builder: (context, snapshot){
      // TODO error
      if (snapshot.hasError){
        return const Text("Error");
      }

      // TODO loading..
      if ( snapshot.connectionState == ConnectionState.waiting){
        return const Text("Loading..");
      }

      // TODO return list view
      return ListView(
        children: snapshot.data!.map<Widget>((userData) => _buildUserListItem).toList(),
      );
    },
    );
  }
  // TODO build individual list title for user
  Widget _buildUserListItem(Map<String, dynamic> userData, BuildContext context){
    // TODO display all users except current user
    return UserTitle();
  }
}
