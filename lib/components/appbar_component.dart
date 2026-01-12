import 'package:flutter/material.dart';
import '../utils/colors.dart';

class AppBarComponent extends StatelessWidget implements PreferredSizeWidget {

  static const double height = 64;
  static const double iconSize = 26;

  final IconData leftIcon;
  final IconData rightIcon;
  final VoidCallback? onLeftTap;
  final VoidCallback? onRightTap;
  final Color? backgroundColor;

  const AppBarComponent({
    super.key,
    required this.leftIcon,
    required this.rightIcon,
    this.onLeftTap,
    this.onRightTap,
    this.backgroundColor,
  });


  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor ?? AppColors.background,
      elevation: 0,
      toolbarHeight: height,
      centerTitle: false,
      leading: IconButton(
        iconSize: iconSize,
        icon: Icon(
          leftIcon,
          color: AppColors.textPrimary,
        ),
        onPressed: onLeftTap,
      ),
      actions: [
        IconButton(
          iconSize: iconSize,
          icon: Icon(
            rightIcon,
            color: AppColors.textPrimary,
          ),
          onPressed: onRightTap,
        ),
      ],
    );
  }

  static SliverAppBar sliver({
    required IconData leftIcon,
    required IconData rightIcon,
    VoidCallback? onLeftTap,
    VoidCallback? onRightTap,
    Color? backgroundColor,
    bool floating = true,
    bool snap = true,
    bool pinned = false,
  }) {
    return SliverAppBar(
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor ?? AppColors.background,
      elevation: 0,
      floating: floating,
      snap: snap,
      pinned: pinned,
      toolbarHeight: height,
      leading: IconButton(
        iconSize: iconSize,
        icon: Icon(
          leftIcon,
          color: AppColors.textPrimary,
        ),
        onPressed: onLeftTap,
      ),
      actions: [
        IconButton(
          iconSize: iconSize,
          icon: Icon(
            rightIcon,
            color: AppColors.textPrimary,
          ),
          onPressed: onRightTap,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(height);
}
