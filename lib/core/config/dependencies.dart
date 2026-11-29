import 'package:mensa_app/data/services/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

/// Shared providers for all configurations.
List<SingleChildWidget> sharedProviders = [
  Provider(create: (context) => HiveService()),
];
