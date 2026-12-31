import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/checklist_item.dart';
import 'models/ghat_route.dart';
import 'screens/checklist_screen.dart';
import 'screens/drive_mode_screen.dart';
import 'screens/home_screen.dart';
import 'screens/routes_screen.dart';
import 'screens/sos_screen.dart';
import 'theme/app_theme.dart';

class HillDriveGuideApp extends StatefulWidget {
  const HillDriveGuideApp({super.key});

  @override
  State<HillDriveGuideApp> createState() => _HillDriveGuideAppState();
}

class _HillDriveGuideAppState extends State<HillDriveGuideApp> {
  static const _checklistKey = 'hilldriveguide_checklist_ids';
  static const _themeKey = 'hilldriveguide_theme_option';

  int _selectedIndex = 0;
  AppThemeOption _themeOption = AppThemeOption.system;
  final Set<String> _checkedIds = {};

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedChecks = prefs.getStringList(_checklistKey);
    final savedTheme = prefs.getString(_themeKey);
    if (!mounted) return;
    setState(() {
      if (savedChecks != null) {
        _checkedIds
          ..clear()
          ..addAll(savedChecks);
      }
      if (savedTheme != null) {
        _themeOption = AppThemeOption.values.firstWhere(
          (e) => e.name == savedTheme,
          orElse: () => AppThemeOption.system,
        );
      }
    });
  }

  Future<void> _toggleChecklist(String id) async {
    setState(() {
      if (!_checkedIds.add(id)) {
        _checkedIds.remove(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, _checkedIds.toList());
  }

  Future<void> _resetChecklist() async {
    setState(_checkedIds.clear);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_checklistKey);
  }

  Future<void> _setThemeOption(AppThemeOption option) async {
    setState(() => _themeOption = option);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, option.name);
  }

  ThemeData get _activeLightTheme =>
      _themeOption == AppThemeOption.fogNight ? AppTheme.fogNight : AppTheme.light;

  ThemeData get _activeDarkTheme =>
      _themeOption == AppThemeOption.fogNight ? AppTheme.fogNight : AppTheme.dark;

  ThemeMode get _themeMode => switch (_themeOption) {
        AppThemeOption.system => ThemeMode.system,
        AppThemeOption.light => ThemeMode.light,
        AppThemeOption.dark => ThemeMode.dark,
        AppThemeOption.fogNight => ThemeMode.dark,
      };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HillDriveGuide',
      debugShowCheckedModeBanner: false,
      theme: _activeLightTheme,
      darkTheme: _activeDarkTheme,
      themeMode: _themeMode,
      home: Builder(
        builder: (navContext) {
          final destinations = <Widget>[
            HomeScreen(
              onStartDrive: () {
                Navigator.of(navContext).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        DriveModeScreen(route: sampleGhatRoutes.first),
                  ),
                );
              },
              onOpenRoutes: () => setState(() => _selectedIndex = 1),
              onOpenChecklist: () => setState(() => _selectedIndex = 2),
              onOpenSos: () => setState(() => _selectedIndex = 3),
              checklistCompleted: _checkedIds.length,
              checklistTotal: defaultChecklistItems.length,
              themeOption: _themeOption,
              onThemeChanged: _setThemeOption,
            ),
            const RoutesScreen(),
            ChecklistScreen(
              checkedIds: _checkedIds,
              onToggle: _toggleChecklist,
              onReset: _resetChecklist,
            ),
            const SosScreen(),
          ];

          return Scaffold(
            body: IndexedStack(index: _selectedIndex, children: destinations),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.alt_route_outlined),
                  selectedIcon: Icon(Icons.alt_route),
                  label: 'Routes',
                ),
                NavigationDestination(
                  icon: Icon(Icons.checklist_outlined),
                  selectedIcon: Icon(Icons.checklist),
                  label: 'Checklist',
                ),
                NavigationDestination(
                  icon: Icon(Icons.sos_outlined),
                  selectedIcon: Icon(Icons.sos),
                  label: 'SOS',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
