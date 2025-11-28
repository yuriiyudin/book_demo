import 'package:books_app_yudin/core/constants/app_colors.dart';
import 'package:books_app_yudin/core/di/di.dart';
import 'package:books_app_yudin/core/theme/theme_notifier.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.title});
  final String? title;

  @override
  Widget build(BuildContext context) {
    final themeNotifier = di.get<ThemeNotifier>();
    return AppBar(
      iconTheme: IconThemeData(
        color: themeNotifier.isLight ? AppColors.black : AppColors.white,
      ),
      title: Center(child: Text(title ?? '')),
      elevation: 4,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: IconButton(
            style: ButtonStyle(
              backgroundColor: themeNotifier.isLight
                  ? WidgetStatePropertyAll(AppColors.black)
                  : WidgetStatePropertyAll(AppColors.white),
            ),
            onPressed: () {
              themeNotifier.switchTheme();
            },
            icon: Icon(
              color: themeNotifier.isLight
                  ? Colors.white
                  : const Color.fromARGB(255, 254, 183, 84),
              themeNotifier.isLight
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
