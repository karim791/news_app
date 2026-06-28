import 'package:flutter/material.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';

class GeneralButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const GeneralButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: size.height * .13,
          width: size.width * .13,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.grey2,
          ),
          child: Icon(icon, size: size.height * 0.035),
        ),
      ),
    );
  }
}
