// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:recepies_app/screens/tabsscreen.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  Widget menu_builder(String title, IconData icon, Function navigator) {
    return ListTile(
      leading: Icon(
        icon,
        size: 26,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: 'RobotoCondensed',
          fontSize: 24,
        ),
      ),
      onTap: navigator(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerLeft,
            color: const Color.fromARGB(255, 255, 119, 0),
            width: double.infinity,
            padding: EdgeInsets.all(20),
            height: 100,
            child: Text(
              'Tabs',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w900,
                fontFamily: 'Raleway',
              ),
            ),
          ),
          ListTile(
            leading: Icon(
              Icons.restaurant,
              size: 26,
            ),
            title: Text(
              'Meals',
              style: TextStyle(
                fontFamily: 'RobotoCondensed',
                fontSize: 24,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/');
            },
          ),

          ListTile(
            leading: Icon(
              Icons.filter_alt_outlined,
              size: 26,
            ),
            title: Text(
              'Filters',
              style: TextStyle(
                fontFamily: 'RobotoCondensed',
                fontSize: 24,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/filters_screen');
            },
          ),

          // menu_builder(
          //   'Meals',
          //   Icons.restaurant,
          //   () {},
          // ),

          // menu_builder(
          //   'Filter',
          //   Icons.filter_alt_outlined,
          //   () {
          //     Navigator.of(context).pushNamed('/filters_screen');
          //   },
          // ),
        ],
      ),
    );
  }
}
