import 'package:flutter/material.dart';

import 'contact_list_display_screen.dart';
import 'favContact_disply_screen.dart';

class HomePageScreen extends StatefulWidget {

   HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  int currentPage=0;
  List<Widget>_pages=[
    contactListPage(),
    favContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contacts")),
      body:IndexedStack(
        index: currentPage,
        children: _pages,
      ) ,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value){
          setState(() {
            currentPage=value;
          });
        },
        currentIndex:currentPage ,
        iconSize: 30,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.contacts), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
        ],
      ),
    );
  }
}
