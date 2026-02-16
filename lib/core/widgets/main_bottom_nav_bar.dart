import 'package:flutter/material.dart';

import '../../config/theme/app_colors.dart';

class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });
  final int currentIndex;
  final void Function(int)? onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: AppColors.whiteColor,
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: [
        NavigationDestination(icon: Icon(Icons.person), label: 'Authors'),
        NavigationDestination(
          icon: Icon(Icons.menu_book_sharp),
          label: 'Books',
        ),
      ],
      // selectedItemColor: Theme.of(context).primaryColor,
      // unselectedItemColor: Theme.of(context).colorScheme.onSurfaceVariant,
      // selectedLabelStyle: TextStyle(
      //   color: Theme.of(context).primaryColor,
      //   fontWeight: FontWeight.w600,
      //   fontSize: 12.0,
      // ),
      // unselectedLabelStyle: TextStyle(
      //   color: Theme.of(context).colorScheme.onSurfaceVariant,
      //   fontWeight: FontWeight.w600,
      //   fontSize: 12.0,
      // ),
    );
  }
}
