import 'package:bitcoin_back/services/storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/locator.dart';
import '../../utils/base_notifier.dart';
import '../states/auth_state.dart';

final authProvider = StateNotifierProvider((_) => AuthNotifier());

class AuthNotifier extends BaseNotifier<AuthState> {
  AuthNotifier() : super(InitialAuthState()) {
    checkAuthentication();
  }

  Future<void> checkAuthentication() async {
    await runSafely(() async {
      final accessToken = locator<StorageService>().getAccessToken();
      await Future.delayed(Duration(seconds: 3));
      if (accessToken != null) {
        state = AuthenticatedAuthState();
      } else {
        state = UnauthenticatedAuthState();
      }
    });
  }

  @override
  void handleError(String message) {
    state = ErrorAuthState(message: message);
  }
}
