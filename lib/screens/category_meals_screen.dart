// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:recepies_app/widgets/meals_item.dart';
import '../models/meals.dart';

class CategoryMeals extends StatefulWidget {
  final List<Meals> availableMeals;
  CategoryMeals(this.availableMeals);

  @override
  State<CategoryMeals> createState() => _CategoryMealsState();
}

class _CategoryMealsState extends State<CategoryMeals> {
  String categorytitle = '';
  List<Meals> displayedMeals = [];

  @override
  void initState() {}

  @override
  void didChangeDependencies() {
    final routArgs =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    categorytitle = routArgs['title'].toString();
    final categoryid = routArgs['id'];

    displayedMeals = widget.availableMeals.where((meal) {
      return meal.categories.contains(categoryid);
    }).toList();

    super.didChangeDependencies();
  }

  void _removeMeal(String mealid) {
    setState(() {
      displayedMeals.removeWhere((element) => element.id == mealid);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          categorytitle,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: ListView.builder(
        itemBuilder: (cxt, index) {
          return MealsItem(
            steps: displayedMeals[index].steps,
            ingredients: displayedMeals[index].ingredients,
            id: displayedMeals[index].id,
            title: displayedMeals[index].title,
            imageUrl: displayedMeals[index].imageUrl,
            duration: displayedMeals[index].duration,
            complexity: displayedMeals[index].complexity,
            affordability: displayedMeals[index].affordability,
          );
        },
        itemCount: displayedMeals.length,
      ),
    );
  }
}
