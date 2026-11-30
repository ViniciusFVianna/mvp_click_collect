import 'package:material_ui/material_ui.dart';
import 'package:web_app/app/setup.dart';

import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Setup.I();
  runApp(const App());
}
