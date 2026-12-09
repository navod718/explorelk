import 'package:material_ui/material_ui.dart';
import 'package:explorelk/screens/explore_screen.dart';
import 'package:explorelk/screens/places_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    ExploreScreen(),
    PlacesScreen(),
  ];

  void _showImageCredits(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Image Credits'),
        content: const SingleChildScrollView(
          child: Text(
            'Destination photographs from Wikimedia Commons:\n'
            '• Sigiriya — Jakub Hałun (CC BY 4.0)\n'
            '• Nine Arch Bridge — Janith Pramuditha (CC BY-SA 4.0)\n'
            '• Galle Fort — Daibo Taku (CC BY 3.0)\n'
            '• Mirissa Beach — Thedani Karasnagoda (CC BY-SA 4.0)\n'
            '• Temple of the Tooth — Yercaud-elango (CC BY-SA 4.0)\n'
            '• Yala National Park — Sathsara Panchali (CC BY-SA 4.0)\n'
            '• Gregory Lake — Kalana Jayatilake (CC BY-SA 4.0)\n'
            '• Dambulla Cave Temple — Pierre André Leclercq (CC BY 4.0)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'ExploreLK' : 'My Places'),
        actions: [
          IconButton(
            tooltip: 'Image Credits',
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showImageCredits(context),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'My Places',
          ),
        ],
      ),
    );
  }
}
