import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/main_bottom_nav_bar.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.shell,
      bottomNavigationBar: MainBottomNavBar(
        currentIndex: widget.shell.currentIndex,
        onTap: (index) => widget.shell.goBranch(index),
      ),
    );
  }
}
