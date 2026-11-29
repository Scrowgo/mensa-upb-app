import 'package:material_ui/material_ui.dart';
import 'package:mensa_app/data/repositories/repositories.dart';
import 'package:mensa_app/data/services/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'core/config/dependencies.dart';
import 'main.dart';

/// Staging config entry point.
/// Launch with `flutter run --target lib/main_staging.dart`.
/// Uses remote data from a server.
void main() async {
  await initializeApp();

  runApp(MultiProvider(providers: providersStaging, child: const MensaApp()));
}

/// Configure dependencies for staging environment.
/// This dependency list uses repositories that connect to a remote server.
List<SingleChildWidget> get providersStaging {
  return [
    ...sharedProviders,
    Provider(create: (context) => MensaApiService()),
    Provider(
      create: (context) =>
          DishRepositoryRemote(
                hiveService: context.read<HiveService>(),
                mensaApiService: context.read<MensaApiService>(),
              )
              as DishRepository,
    ),
  ];
}
