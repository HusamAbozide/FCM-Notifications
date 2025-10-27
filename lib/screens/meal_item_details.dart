// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:recepies_app/models/meals.dart';
import '../widgets/meals_item.dart';
import '../dummy_data.dart';

class MealDetails extends StatelessWidget {
  Function tooglefavorite;
  Function isFavorite;
  MealDetails(this.tooglefavorite, this.isFavorite);

  Widget BuildsectionTitle(BuildContext context, String title) {
    return Container(
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  Widget Buildsection(Widget child) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Container(
          // margin: EdgeInsets.symmetric(vertical: ),
          decoration: BoxDecoration(color: Color.fromARGB(255, 246, 229, 210)),
          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          //color: Colors.purple[50],
          height: 180,
          width: 350,
          child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mealid = ModalRoute.of(context)!.settings.arguments as String;
    final selectedmeal = DUMMY_MEALS.firstWhere((meal) => meal.id == mealid);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${selectedmeal.title}',
          softWrap: true,
          overflow: TextOverflow.fade,
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              alignment: Alignment.center,
              height: 250,
              width: 390,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  selectedmeal.imageUrl,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            BuildsectionTitle(context, 'Ingredients'),
            SizedBox(
              height: 5,
            ),
            Buildsection(
              ListView.builder(
                itemBuilder: (ctx, index) =>
                    Text('* ${selectedmeal.ingredients[index]}'),
                itemCount: selectedmeal.ingredients.length,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            BuildsectionTitle(context, 'Steps'),
            Buildsection(
              ListView.builder(
                itemBuilder: (ctx, index) =>
                    Text('* ${selectedmeal.steps[index]}'),
                itemCount: selectedmeal.steps.length,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 255, 119, 0),
        child:
            Icon(isFavorite(mealid) ? Icons.star : Icons.star_border_outlined),
        onPressed: () => tooglefavorite(mealid),
      ),
    );
  }
}
