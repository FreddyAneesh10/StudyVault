import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_vault/core/constants/app_colors.dart';
import 'package:study_vault/core/constants/app_images.dart';
import 'package:study_vault/core/utils/screen_utils.dart';

import '../../../core/routes/app_go_router.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/auth_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  void _navigate() async {
    await Future.delayed(const Duration(seconds: 2));

    final loggedIn = await AuthStorage.isLoggedIn();

    if (!mounted) return;

    if (loggedIn) {
      context.go(AppRoutes.notesScreen);
    } else {
      context.go(AppRoutes.authScreen);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/tool.png',
              height: 43,
              color: AppColors.yellow,
            ),
            SizedBox(width: 5),
            Text("StudyVault", style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
