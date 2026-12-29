import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_grid.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Омилени рецепти')),
        body: ValueListenableBuilder<List<Meal>>(
          valueListenable: FavoritesService.favorites,
          builder: (context, meals, _) => meals.isEmpty
              ? const Center(child: Text('Немате омилени рецепти'))
              : MealGrid(meals: meals),
        ),
      );
}
