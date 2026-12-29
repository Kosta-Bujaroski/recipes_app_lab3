import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesService {
  static const _key = 'favorites';
  static final favorites = ValueNotifier<List<Meal>>([]);

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    favorites.value = (prefs.getStringList(_key) ?? [])
        .map((item) => Meal.fromJson(jsonDecode(item)))
        .toList();
  }

  static bool isFavorite(String id) => favorites.value.any((m) => m.id == id);

  static Future<void> toggle(Meal meal) async {
    favorites.value = isFavorite(meal.id)
        ? favorites.value.where((m) => m.id != meal.id).toList()
        : [...favorites.value, meal];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _key, favorites.value.map((m) => jsonEncode(m.toJson())).toList());
  }
}
