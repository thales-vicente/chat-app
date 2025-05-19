import 'package:chat_app/components/my_drawer.dart';
import 'package:chat_app/services/auth/auth_service.dart';
import 'package:chat_app/services/chat/chat_services.dart';
import 'package:flutter/material.dart';

import '../components/user_title.dart';
import 'chat_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // TODO chat & auth service
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,
      ),
      drawer: const MyDrawer(),
      body: _buildUserList(),
    );
  }

  // TODO build a list of users except for the current logged in user
  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUsersStream(), builder: (context, snapshot) {
      // TODO error
      if (snapshot.hasError) {
        return const Text("Error");
      }

      // TODO loading..
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Text("Loading..");
      }

      // TODO return list view
      return ListView(
        children: snapshot.data!.map<Widget>((userData) =>
            _buildUserListItem(userData, context)).toList(),
      );
    },
    );
  }

  // TODO build individual list title for user
  Widget _buildUserListItem(Map<String, dynamic> userData,
      BuildContext context) {
    // TODO display all users except current user
    if (userData["email"] != _authService.getCurrentUser()!.email) {
      return UserTitle(
        text: userData["email"],
        onTap: () {
          // TODO tapped on a user -> go to chat page
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>
                ChatPage(
                  receiverEmail: userData["email"],
                  receiverID: userData["uid"],
                ),
            ),
          );
        },
      );
    } else {
      return Container();
    }
  }
}
