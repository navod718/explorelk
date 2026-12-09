import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/screens/home_screen.dart';
import 'package:explorelk/viewmodels/places_view_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PlacesViewModel(),
      child: MaterialApp(
        title: 'ExploreLK',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF125D4D),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
