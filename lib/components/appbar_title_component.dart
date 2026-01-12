import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/apptextstyle.dart';

class AppBarTitleComponent extends StatelessWidget
    implements PreferredSizeWidget {

  static const double height = 64;
  static const double iconSize = 18;

  final String title;
  final IconData leftIcon;
  final IconData rightIcon;
  final VoidCallback? onLeftTap;
  final VoidCallback? onRightTap;
  final Color? backgroundColor;

  const AppBarTitleComponent({
    super.key,
    required this.title,
    required this.leftIcon,
    required this.rightIcon,
    this.onLeftTap,
    this.onRightTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColors.background,
      elevation: 0,
      toolbarHeight: height,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Row(
        children: [
          IconButton(
            iconSize: iconSize,
            onPressed: onLeftTap,
            icon: Icon(
              leftIcon,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            title,
            style: AppTextStyle.subheading,
          ),
        ],
      ),
      actions: [
        IconButton(
          iconSize: iconSize,
          onPressed: onRightTap,
          icon: Icon(
            rightIcon,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(height);
}
