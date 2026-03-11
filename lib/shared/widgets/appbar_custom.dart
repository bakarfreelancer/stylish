import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_sizes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const Icon(Icons.notes),
      centerTitle: true,
      title: Image.asset('assets/images/logo.png', width: 100),
      actions: [
        Padding(
          padding: const EdgeInsets.all(AppSizes.sm),
          child: GestureDetector(
            onTap: () {},
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Color(0xFFA94649),
              backgroundImage: null,
              child: const Icon(Icons.person, size: 20, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
