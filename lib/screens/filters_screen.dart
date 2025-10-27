// ignore_for_file: prefer_const_constructors, prefer_final_fields, unused_field, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:recepies_app/widgets/home_drawer.dart';

class FilterScreen extends StatefulWidget {
  final Function saveFilters;
  Map<String, bool> currentFilters;
  FilterScreen(
    this.currentFilters,
    this.saveFilters,
  );

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  bool _glutenfree = false;
  bool _vegetarian = false;
  bool _vegan = false;
  bool _lactosefree = false;

  @override
  void initState() {
    _glutenfree = widget.currentFilters['gluten'] as bool;
    _vegetarian = widget.currentFilters['vegetarian'] as bool;
    _vegan = widget.currentFilters['vegan'] as bool;
    _lactosefree = widget.currentFilters['lactose'] as bool;
    super.initState();
  }

  Widget _buildSwitchtileList(
      String title, String subtitle, bool value, Function(bool) updateValue) {
    return SwitchListTile(
      activeColor: Color.fromARGB(255, 255, 119, 0),
      title: Text(title),
      contentPadding: EdgeInsets.all(20),
      subtitle: Text(subtitle),
      value: value,
      onChanged: updateValue,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: HomeDrawer(),
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () {
              Map<String, bool> selectedFilters = {
                'gluten': _glutenfree,
                'lactose': _lactosefree,
                'vegan': _vegan,
                'vegetarian': _vegetarian,
              };
              widget.saveFilters(selectedFilters);
            },
            disabledColor: Colors.white,
            color: Colors.white,
          ),
        ],
        title: Text('My Filters'),
      ),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(20),
            child: Text(
              "Adjust you meal selection.",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView(
              children: <Widget>[
                _buildSwitchtileList('Gluten-Free',
                    'Include only gluten-free meals.', _glutenfree, (newValue) {
                  setState(() {
                    _glutenfree = newValue;
                  });
                }),
                _buildSwitchtileList(
                    'Lactose-Free',
                    'Include only lactose-free meals.',
                    _lactosefree, (newValue) {
                  setState(() {
                    _lactosefree = newValue;
                  });
                }),
                _buildSwitchtileList(
                    'Vegetarian', 'Include only Vegetarian meals.', _vegetarian,
                    (newValue) {
                  setState(() {
                    _vegetarian = newValue;
                  });
                }),
                _buildSwitchtileList(
                    'Vegan', 'Include only vegan meals.', _vegan, (newValue) {
                  setState(() {
                    _vegan = newValue;
                  });
                }),
              ],
            ),
          ),
          FloatingActionButton(
            backgroundColor: Color.fromARGB(255, 255, 119, 0),
            onPressed: () {
              Map<String, bool> selectedFilters = {
                'gluten': _glutenfree,
                'lactose': _lactosefree,
                'vegan': _vegan,
                'vegetarian': _vegetarian,
              };
              widget.saveFilters(selectedFilters);
            },
            child: Icon(
              Icons.save,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
