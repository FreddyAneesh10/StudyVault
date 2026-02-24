import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_vault/core/constants/app_colors.dart';
import 'package:study_vault/core/utils/screen_utils.dart';
import 'package:study_vault/views/widgets/custom_elevated_button_widget.dart';
import 'package:study_vault/views/widgets/custom_text_field_widget.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/routes/app_go_router.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/auth_storage.dart';
import '../../../core/utils/snack_bar_utils.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isObscure = true;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final TextStyle? bodySmall = Theme.of(context).textTheme.bodySmall;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight(context, dividedBy: 8)),
            Center(
              child: Image.asset(
                AppImages.login,
                color: AppColors.yellow,
                height: 100,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Welcome Back!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.yellow,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),

            Text(
              textAlign: TextAlign.center,
              "Sign in to access and organize your campus notes",
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.grey),
            ),
            Text(
              textAlign: TextAlign.center,
              "efficiently and stay on top of your studies.",
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.grey),
            ),
            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Email address',
                    style: bodySmall?.copyWith(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 15),
                  CustomTextFieldWidget(
                    hintText: 'Enter Email address',
                    controller: _emailController,
                    height: 44,
                    showAsterisk: true,
                  ),
                  SizedBox(height: 30),
                  Text(
                    'Password',
                    style: bodySmall?.copyWith(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 15),
                  CustomTextFieldWidget(
                    hintText: 'Enter Password',
                    controller: _passwordController,
                    height: 44,
                    showAsterisk: true,
                    obscure: _isObscure,
                    suffixIcon: _isObscure
                        ? CupertinoIcons.eye
                        : CupertinoIcons.eye_slash,
                    suffixOnPressed: () {
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                    maxLine: 1,
                  ),
                  Align(
                    alignment: AlignmentGeometry.bottomRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        'Forgot password?',
                        style: bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.yellow,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomElevatedButtonWidget(
                    text: 'Sign In',
                    onPressed: () async {
                      final email = _emailController.text.trim();
                      final password = _passwordController.text.trim();
                      if (email.isEmpty) {
                        SnackBarUtils.showError(
                          context,
                          'Email address is required',
                        );
                        return;
                      }
                      if (!email.contains('@')) {
                        SnackBarUtils.showWarning(
                          context,
                          'Enter a valid email',
                        );
                        return;
                      }
                      if (password.isEmpty) {
                        SnackBarUtils.showError(
                          context,
                          'Password is required',
                        );
                        return;
                      }
                      if (password.length < 6) {
                        SnackBarUtils.showWarning(
                          context,
                          'Password must be at least 6 characters',
                        );
                        return;
                      }
                      SnackBarUtils.showSuccess(context, 'Login Successful ');
                      await AuthStorage.setLoggedIn(true);
                      context.go(AppRoutes.notesScreen);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
