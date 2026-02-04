import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/di/injection_container.dart';
import '../viewmodels/design_viewmodel.dart';
import '../viewmodels/support_input_viewmodel.dart';
import '../widgets/sidebar_navigation.dart';
import '../widgets/top_navigation_tabs.dart';
import 'design_tab_view.dart';

/// Main application screen with sidebar and content area
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTabIndex = 0;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => sl<DesignViewModel>(),
        ),
        ChangeNotifierProvider(
          create: (_) => sl<SupportInputViewModel>(),
        ),
      ],
      child: Scaffold(
        body: Row(
          children: [
            // Sidebar
            const SidebarNavigation(),
            // Main Content
            Expanded(
              child: Column(
                children: [
                  // Top Navigation
                  TopNavigationTabs(
                    selectedIndex: _selectedTabIndex,
                    onTabSelected: (index) {
                      setState(() {
                        _selectedTabIndex = index;
                      });
                    },
                    isDarkMode: _isDarkMode,
                    onDarkModeToggle: () {
                      setState(() {
                        _isDarkMode = !_isDarkMode;
                      });
                      // TODO: Implement dark mode theme switching
                    },
                    onSaveProject: () {
                      // TODO: Implement save project functionality
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Proyecto guardado (funcionalidad pendiente)'),
                        ),
                      );
                    },
                  ),
                  // Content Area
                  Expanded(
                    child: Container(
                      color: const Color(0xFFF8FAFC),
                      child: _buildTabContent(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return const DesignTabView();
      case 1:
        return _buildPlaceholderTab('Cálculo Eléctrico');
      case 2:
        return _buildPlaceholderTab('Mecánico Postes');
      case 3:
        return _buildPlaceholderTab('Mecánico Conductores');
      case 4:
        return _buildPlaceholderTab('Distancias');
      default:
        return const DesignTabView();
    }
  }

  Widget _buildPlaceholderTab(String tabName) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            '$tabName - En desarrollo',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
