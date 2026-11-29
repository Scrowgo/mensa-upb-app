import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'hive/hive_registrar.g.dart';
import 'main_development.dart' as development;
import 'main_staging.dart' as staging;
import 'routing/router.dart';
import 'ui/core/theme/theme.dart';

void main() async {
  // Launch development config by default
  staging.main();
}

Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapters();
}

class MensaApp extends StatefulWidget {
  const MensaApp({super.key});

  @override
  State<MensaApp> createState() => _MensaAppState();
}

class _MensaAppState extends State<MensaApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createRouter();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EatUPB',
      debugShowCheckedModeBanner: false,
      themeMode: .dark,
      darkTheme: AppTheme.dark,
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}
