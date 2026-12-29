import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'screens/categories_screen.dart';
import 'services/favorites_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  await FavoritesService.load();
  runApp(const RecipesApp());
  NotificationService.init();
}

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Рецепти',
        navigatorKey: NotificationService.navigatorKey,
        scaffoldMessengerKey: NotificationService.messengerKey,
        theme: ThemeData(colorSchemeSeed: Colors.green),
        home: const CategoriesScreen(),
      );
}
