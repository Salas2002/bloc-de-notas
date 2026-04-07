import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/utils/date_utils.dart'; // ✅ Importa esto
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/notes/data/note_repository.dart';
import 'features/notes/providers/notes_provider.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Inicializa Intl PRIMERO
  await AppDateUtils.initialize();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService().init();
  await NotificationService().requestPermission();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NotesProvider(NoteRepository())),
      ],
      child: MaterialApp(
        title: 'NoteFlow',
        theme: AppTheme.lightTheme,
        home: AuthRepository().currentUser != null
            ? const Scaffold(body: Center(child: CircularProgressIndicator()))
            : const LoginScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
