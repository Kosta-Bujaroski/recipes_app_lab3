import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../screens/recipe_screen.dart';
import '../services/meal_service.dart';
import 'meal_card.dart';

class MealGrid extends StatelessWidget {
  final List<Meal> meals;

  const MealGrid({super.key, required this.meals});

  @override
  Widget build(BuildContext context) => GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2),
        itemCount: meals.length,
        itemBuilder: (_, i) => MealCard(
          meal: meals[i],
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  RecipeScreen(recipe: MealService.getRecipe(meals[i].id)),
            ),
          ),
        ),
      );
}
