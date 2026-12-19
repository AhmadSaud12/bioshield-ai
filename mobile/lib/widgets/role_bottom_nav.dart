import 'package:flutter/material.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class RoleBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final String role;

  const RoleBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.role,
  });

  Color _roleColor() {
    switch (role) {
      case 'vet':
        return AppColors.vet;
      case 'manager':
        return AppColors.manager;
      default:
        return AppColors.worker;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _roleColor();
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: color,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'Scan QR'),
        BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'Add Log'),
        BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Advisories'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ],
    );
  }
}
