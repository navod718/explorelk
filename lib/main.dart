import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/firebase_options.dart';
import 'package:explorelk/repositories/firestore_saved_place_repository.dart';
import 'package:explorelk/repositories/saved_place_repository.dart';
import 'package:explorelk/screens/home_shell.dart';
import 'package:explorelk/services/firebase_service.dart';
import 'package:explorelk/theme/app_theme.dart';
import 'package:explorelk/viewmodels/my_places_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final firebaseService = FirebaseService();
  await firebaseService.initialize(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final SavedPlaceRepository? repository = firebaseService.isReady
      ? FirestoreSavedPlaceRepository(uid: firebaseService.uid!)
      : null;

  runApp(
    MyApp(
      repository: repository,
      initialError: firebaseService.errorMessage,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    this.repository,
    this.initialError,
  });

  final SavedPlaceRepository? repository;
  final String? initialError;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MyPlacesViewModel(
        repository: repository,
        initialError: initialError,
      ),
      child: MaterialApp(
        title: 'ExploreLK',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeShell(),
      ),
    );
  }
}
