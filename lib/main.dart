import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'screens/main_screen.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final appState = AppState();
  await appState.loadFromStorage();

  runApp(WorkerListApp(appState: appState));
}

class WorkerListApp extends StatelessWidget {
  final AppState appState;

  const WorkerListApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AppStateProvider(
      state: appState,
      child: MaterialApp(
        title: 'Worker List',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainScreen(),
      ),
    );
  }
}
