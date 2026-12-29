import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_grid.dart';
import '../widgets/search_field.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  late final Future<List<Meal>> _all = MealService.getMeals(widget.category);
  late Future<List<Meal>> _shown = _all;

  void _search(String query) => setState(() {
        _shown = query.trim().isEmpty
            ? _all
            : MealService.searchMeals(query.trim(), widget.category);
      });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.category)),
        body: Column(
          children: [
            SearchField(hint: 'Пребарај јадење', onChanged: _search),
            Expanded(
              child: FutureBuilder<List<Meal>>(
                future: _shown,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return const Center(child: Text('Грешка при вчитување'));
                  }
                  final meals = snapshot.data!;
                  if (meals.isEmpty) {
                    return const Center(child: Text('Нема пронајдени јадења'));
                  }
                  return MealGrid(meals: meals);
                },
              ),
            ),
          ],
        ),
      );
}
