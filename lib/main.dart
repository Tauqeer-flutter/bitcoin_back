import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bitcoin_back.dart';
import 'services/locator.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeServices();
  await locator<StorageService>().init();
  runApp(ProviderScope(child: BitcoinBack()));
}
