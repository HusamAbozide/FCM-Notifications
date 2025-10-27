// ignore_for_file: prefer_const_constructors, prefer_final_fields

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:recepies_app/dummy_data.dart';
import 'package:recepies_app/screens/FavoritesScreen.dart';
import 'package:recepies_app/screens/category_meals_screen.dart';
import 'package:recepies_app/screens/filters_screen.dart';
import 'package:recepies_app/screens/meal_item_details.dart';
import 'package:recepies_app/screens/tabsscreen.dart';
import 'package:recepies_app/widgets/home_drawer.dart';
import 'screens/categories_screen.dart';
import './models/meals.dart';
import 'firebase_options.dart';
import 'api/firebase_api.dart';
import 'screens/group_form_screen.dart';
import 'screens/group_list_screen.dart';

final GlobalKey<NavigatorState> navigationKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseApi().initNotifications();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Map<String, bool> _filters = {
    'gluten': false,
    'lactose': false,
    'vegan': false,
    'vegetarian': false,
  };

  List<Meals> _availableMeals = DUMMY_MEALS;
  List<Meals> _favoriteMeals = [];

  void _setFilters(Map<String, bool> filterData) {
    setState(() {
      _filters = filterData;

      _availableMeals = DUMMY_MEALS.where((meal) {
        if (_filters['gluten']! && !meal.isGlutenfree) {
          return false;
        }
        if (_filters['lactose']! && !meal.isLactosfree) {
          return false;
        }
        if (_filters['vegan']! && !meal.isVegan) {
          return false;
        }
        if (_filters['vegetarian']! && !meal.isVegiterian) {
          return false;
        }
        return true;
      }).toList();
    });
  }

  void _tooglefavorites(String mealid) {
    final favouredindex =
        _favoriteMeals.indexWhere((meal) => mealid == meal.id);
    if (favouredindex >= 0) {
      setState(() {
        _favoriteMeals.removeAt(favouredindex);
      });
    } else {
      setState(() {
        _favoriteMeals.add(
          DUMMY_MEALS.firstWhere((meal) => mealid == meal.id),
        );
      });
    }
  }

  bool isFavorite(String id) {
    return _favoriteMeals.any((meal) => meal.id == id);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigationKey,
      title: 'Recepies',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
            backgroundColor: const Color.fromARGB(255, 255, 119, 0)),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Raleway-Black',
        textTheme: ThemeData.light().textTheme.copyWith(
            bodyLarge: TextStyle(color: Colors.black, fontFamily: 'Raleway'),
            bodyMedium: TextStyle(color: Colors.black, fontFamily: 'Raleway'),
            titleLarge: TextStyle(
              fontSize: 20,
              fontFamily: 'Raleway',
              fontWeight: FontWeight.bold,
            )),
      ),
      //home: TabsScreen(),
      initialRoute: '/',
      routes: {
        '/': (context) => TabsScreen(_favoriteMeals),
        '/favorites_screen': (context) => FavoritesScreen(_favoriteMeals),
        '/category-meal': (context) => CategoryMeals(_availableMeals),
        '/meal_item_details': (context) =>
            MealDetails(_tooglefavorites, isFavorite),
        'categories_screen': (context) => CategoriesScreen(),
        '/filters_screen': (context) => FilterScreen(
              _filters,
              _setFilters,
            ),
        '/group_form': (context) => const GroupFormScreen(),
        '/group_list': (context) => const GroupListScreen(),
      },
      // onGenerateRoute: (settings) {
      //   print(settings.arguments);
      //   return MaterialPageRoute(builder: (context) => TabsScreen());
      // },
      // onUnknownRoute: (settings) {
      //   return MaterialPageRoute(
      //     builder: (context) => TabsScreen(),
      //   );
      // },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text(widget.title),
      ),
      body: Center(
        child: Text('Navigator'),
      ),
    );
  }
}
