import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text("Recipe Finder"),
      actions: [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            iconColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {},
          label: const Text("Favorites", style: TextStyle(color: Colors.white)),
          icon: const Icon(Icons.favorite_border_outlined),
        ),
      ],
    );
  }

  @override
  //determines fix height of the toolbar
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
