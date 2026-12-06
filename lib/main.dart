import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/screens/home_shell.dart';
import 'package:explorelk/theme/app_theme.dart';
import 'package:explorelk/viewmodels/my_places_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MyPlacesViewModel(),
      child: MaterialApp(
        title: 'ExploreLK',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeShell(),
      ),
    );
  }
}