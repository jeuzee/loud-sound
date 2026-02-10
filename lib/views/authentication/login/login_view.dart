import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loud_sound/state/auth/providers/authentication_provider.dart';
import 'package:loud_sound/state/theme/theme_provider.dart';
import 'package:loud_sound/views/constants/app_colors.dart';
import 'package:loud_sound/views/constants/strings.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  bool showAppSnackBar = false;

  Future<void> _signInWithGoogle() async {
    try {
      final authProvider = ref.read(authenticationProvider.notifier);
      await authProvider.loginWithGoogleAccount();
      if (!mounted) return;
    } catch (e) {
      if (!mounted) return;
      showAppSnackBar = true;
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.appName),
        actions: [
          IconButton(
            onPressed: themeNotifier.toggleTheme,
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 5,
          children: [
            const SizedBox(height: 40),
            Image.asset('assets/logo.png', width: 350, height: 350),
            Text(
              Strings.welcomeToAppName,
              style: TextStyle(
                fontSize: 28,
                color: theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              Strings.signInAndListenToMusic,
              style: TextStyle(
                fontSize: 18,
                color: theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              Strings.uploadYourOwnMusic,
              style: TextStyle(
                fontSize: 18,
                color: theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              Strings.likeAndCommentOnOthersMusic,
              style: TextStyle(
                fontSize: 18,
                color: theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.maxFinite,
              child: ElevatedButton.icon(
                onPressed: _signInWithGoogle,
                label: Text(
                  Strings.signInWithGoogle,
                  style: TextStyle(
                    fontSize: 20,
                    color: theme.brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: theme.brightness == Brightness.dark
                      ? Colors.black
                      : Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  side: BorderSide(color: AppColors.primaryColor!, width: 3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
