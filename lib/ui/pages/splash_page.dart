import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../app_routes/app_routes.dart';
import '../notifier/auth_notifier.dart';
import '../states/auth_state.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer(
        builder: (context, ref, child) {
          ref.listen(authProvider, (prev, next) {
            if (next is AuthenticatedAuthState) {
              context.pushReplacementNamed(AppRoutes.home);
            } else if (next is UnauthenticatedAuthState) {
              context.pushReplacement(AppRoutes.login);
            }
          });
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                CircularProgressIndicator(),
                Text('BITCOIN BACK', style: TextStyle(fontSize: 24.sp)),
              ],
            ),
          );
        },
      ),
    );
  }
}
