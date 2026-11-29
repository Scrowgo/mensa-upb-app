import 'package:material_ui/material_ui.dart';
import 'package:mensa_app/data/repositories/repositories.dart';
import 'package:mensa_app/data/services/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'core/config/dependencies.dart';
import 'data/services/mensa_api/mensa_api_service_mock.dart';
import 'main.dart';

/// Development config entry point.
/// Launch with `flutter run --target lib/main_development.dart`.
/// Uses local data.
void main() async {
  await initializeApp();

  runApp(
    MultiProvider(providers: providersDevelopment, child: const MensaApp()),
  );
}

/// Configure dependencies for local development.
/// This dependency list uses repositories that provide local data.
List<SingleChildWidget> get providersDevelopment {
  return [
    ...sharedProviders,
    Provider(create: (context) => MensaApiServiceMock()),
    Provider(
      create: (context) =>
          DishRepositoryRemote(
                hiveService: context.read<HiveService>(),
                mensaApiService: context.read<MensaApiServiceMock>(),
              )
              as DishRepository,
    ),
  ];
}
