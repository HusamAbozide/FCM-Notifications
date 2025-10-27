// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:recepies_app/models/meals.dart';
import 'package:recepies_app/screens/FavoritesScreen.dart';
import 'package:recepies_app/screens/categories_screen.dart';
import 'package:recepies_app/screens/group_form_screen.dart';
import 'package:recepies_app/screens/group_list_screen.dart';
import 'package:recepies_app/widgets/home_drawer.dart';

class TabsScreen extends StatefulWidget {
  List<Meals> _favoriteMeals;
  TabsScreen(this._favoriteMeals);

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  List<Map<String, dynamic>> _pages = [];
  int _selectedpageIndex = 0;

  @override
  void initState() {
    _pages = [
      {
        'page': CategoriesScreen(),
        'title': 'Categories',
      },
      {
        'page': FavoritesScreen(widget._favoriteMeals),
        'title': 'My Favorites',
      },
      {
        'page': GroupFormScreen(),
        'title': 'Form',
      },
      {
        'page': GroupListScreen(),
        'title': 'Group List',
      }
    ];

    super.initState();
  }

  void _selectpage(int index) {
    setState(() {
      _selectedpageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: HomeDrawer(),
      appBar: AppBar(
        title: Text(
          _pages[_selectedpageIndex]['title'],
          //style: TextStyle(color: Colors.white),
        ),
      ),
      body: _pages[_selectedpageIndex]['page'],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedFontSize: 14.0,
        currentIndex: _selectedpageIndex,
        onTap: _selectpage,
        backgroundColor: const Color.fromARGB(255, 255, 119, 0),
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.category,
              //color: Colors.white,
            ),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.star,
              //color: Colors.white,
            ),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.list,
              //color: Colors.white,
            ),
            label: 'Form',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.list,
              //color: Colors.white,
            ),
            label: 'Group List',
          ),
        ],
      ),
    );
  }
}
