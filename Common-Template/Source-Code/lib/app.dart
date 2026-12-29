import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'screens/home_shell.dart';
import 'theme/app_theme.dart';
import 'utilities/constants.dart';

class LicensiaApp extends StatelessWidget {
  const LicensiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      home: const HomeShell(),
    );
  }
}
