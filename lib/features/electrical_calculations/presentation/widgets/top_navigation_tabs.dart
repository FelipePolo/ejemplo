import 'package:flutter/material.dart';
import '../../../../core/utils/constants.dart';

/// Top navigation tabs widget
class TopNavigationTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;
  final bool isDarkMode;
  final VoidCallback onDarkModeToggle;
  final VoidCallback onSaveProject;

  const TopNavigationTabs({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.isDarkMode,
    required this.onDarkModeToggle,
    required this.onSaveProject,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'Diseño',
      'Cálculo Eléctrico',
      'Mecánico Postes',
      'Mecánico Conductores',
      'Distancias',
    ];

    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppConstants.borderColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Tabs
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                final isSelected = index == selectedIndex;
                return _buildTab(
                  label: tabs[index],
                  isSelected: isSelected,
                  onTap: () => onTabSelected(index),
                );
              },
            ),
          ),
          // Dark Mode Toggle
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: AppConstants.textSecondary,
            ),
            onPressed: onDarkModeToggle,
            tooltip: 'Toggle Dark Mode',
          ),
          const SizedBox(width: 8),
          // Save Project Button
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            child: ElevatedButton.icon(
              onPressed: onSaveProject,
              icon: const Icon(Icons.save, size: 18),
              label: const Text('Guardar Proyecto'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.borderRadius),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected
                  ? AppConstants.primaryBlue
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: isSelected
                ? AppConstants.primaryBlue
                : AppConstants.textSecondary,
          ),
        ),
      ),
    );
  }
}
