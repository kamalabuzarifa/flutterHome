import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 25,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('your ID number'),
            accountEmail: Text('Student name'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                'A',
                style: TextStyle(fontSize: 30.0, color: Colors.teal),
              ),
            ),
            decoration: BoxDecoration(color: Colors.teal),
          ),
          const ListTile(
            leading: Icon(Icons.email),
            title: Text('student@gmail.com'),
          ),
          const Divider(),
          const ListTile(leading: Icon(Icons.inbox), title: Text('Inbox')),
          const ListTile(
            leading: Icon(Icons.people),
            title: Text('Contact Us'),
          ),
          const ListTile(
            leading: Icon(Icons.local_offer),
            title: Text('Offers'),
          ),
        ],
      ),
    );
  }
}
