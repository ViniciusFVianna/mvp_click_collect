import 'package:front_adm/app/setup.dart';
import 'package:material_ui/material_ui.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Setup.I();
  runApp(const App());
}