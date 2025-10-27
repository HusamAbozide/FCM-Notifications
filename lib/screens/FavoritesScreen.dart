import 'package:flutter/material.dart';
import 'package:recepies_app/models/meals.dart';
import 'package:recepies_app/widgets/meals_item.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meals> favoriteMeals; // make it final
  FavoritesScreen(this.favoriteMeals);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: favoriteMeals.isEmpty
          ? Center(
              child: Text(
                'No favorites yet!',
                style: TextStyle(fontSize: 20),
              ),
            )
          : ListView.builder(
              itemCount: favoriteMeals.length,
              itemBuilder: (ctx, index) {
                final meal = favoriteMeals[index];
                return MealsItem(
                  steps: meal.steps,
                  ingredients: meal.ingredients,
                  id: meal.id,
                  title: meal.title,
                  imageUrl: meal.imageUrl,
                  duration: meal.duration,
                  complexity: meal.complexity,
                  affordability: meal.affordability,
                );
              },
            ),
    );
  }
}
