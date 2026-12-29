import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../screens/recipe_screen.dart';
import 'meal_service.dart';

class NotificationService {
  static const _vapidKey = 'BK8qCBPhsr8ZQx-BMmm_Ad1-ukNHTBsD_FMFCcxvb1x95_LPkrU4Mxnzn0l-LBTJ-RW2-HpcOZ4lChWYCZtBLCE';
  static final navigatorKey = GlobalKey<NavigatorState>();
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  static Future<void> init() async {
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();
    final token = await messaging.getToken(vapidKey: kIsWeb ? _vapidKey : null);
    debugPrint('FCM token: $token');

    // Апликацијата е отворена
    FirebaseMessaging.onMessage.listen((message) {
      messengerKey.currentState?.showSnackBar(SnackBar(
        content: Text(message.notification?.title ?? 'Рецепт на денот'),
        action: SnackBarAction(label: 'Види', onPressed: _openRandom),
      ));
    });

    // Клик на нотификација
    FirebaseMessaging.onMessageOpenedApp.listen((_) => _openRandom());
    if (await messaging.getInitialMessage() != null ||
        Uri.base.queryParameters['random'] == '1') {
      _openRandom();
    }
  }

  static void _openRandom() {
    navigatorKey.currentState?.push(MaterialPageRoute(
      builder: (_) => RecipeScreen(recipe: MealService.getRandomRecipe()),
    ));
  }
}
