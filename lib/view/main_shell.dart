import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_app/controller/nav_bar_controller.dart';
import 'package:state_app/view/explore.dart';
import 'package:state_app/view/home.dart';
import 'package:state_app/view/settings.dart';

class MainShell extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = context.watch<NavBarController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(navController.navItems[navController.index].label),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.dark_mode))],
      ),
      body: IndexedStack(
        index: navController.index,
        children: [Home(), Explore(), Settings()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navController.index,
        onDestinationSelected: context.read<NavBarController>().select,
        destinations: [
          for (var item in navController.navItems)
            NavigationDestination(icon: item.icon, label: item.label),
        ],
      ),
    );
  }
}
