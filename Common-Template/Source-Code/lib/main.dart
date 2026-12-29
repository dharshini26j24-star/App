import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/learning_provider.dart';
import 'providers/quiz_provider.dart';
import 'providers/theme_provider.dart';
import 'services/content_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storageService = StorageService();
  await storageService.init();

  const contentService = ContentService();

  final themeProvider = ThemeProvider(storageService);
  final learningProvider = LearningProvider(contentService, storageService);

  await Future.wait([
    themeProvider.load(),
    learningProvider.load(),
  ]);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: learningProvider),
        ChangeNotifierProvider(create: (_) => QuizProvider(contentService)),
      ],
      child: const LicensiaApp(),
    ),
  );
}
