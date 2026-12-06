import 'dart:async';

import 'package:flutter/material.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'core/config/app_runtime.dart';
import 'core/network/warm_up.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const config = AppConfig.fromEnvironment();
  if (!config.isValid) {
    runApp(const ConfigurationApp());
    return;
  }
  // Start waking the server immediately; it overlaps with app initialisation
  // and with the user typing their credentials.
  unawaited(warmUpServer(config.apiBaseUrl));
  try {
    final runtime = await AppRuntime.initialize(config);
    runApp(HomeCircleApp(runtime: runtime));
  } on Object {
    // Never print initialization exceptions: SDK errors may include sensitive values.
    runApp(const ConfigurationApp());
  }
}
