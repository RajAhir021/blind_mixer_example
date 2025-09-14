import 'package:flutter/material.dart';

class CustomBottomNavigation extends StatelessWidget {
  final VoidCallback? onProfilePressed;

  const CustomBottomNavigation({super.key, this.onProfilePressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E5E5), width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.radar, false, true),
          _buildNavItem(Icons.favorite_outline, false, false),
          _buildNavItem(Icons.card_giftcard_outlined, false, true),
          _buildNavItem(Icons.remove_red_eye_outlined, true, true),
          _buildNavItem(Icons.account_circle_outlined, false, true,
              onPressed: onProfilePressed),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      IconData icon,
      bool isActive,
      bool isIcon, {
        VoidCallback? onPressed,
      }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: isActive
            ? BoxDecoration(
          color: const Color.fromRGBO(255, 246, 254, 1),
          borderRadius: BorderRadius.circular(50),
        )
            : null,
        child: isIcon
            ? Icon(
          icon,
          size: 25,
          color: isActive
              ? const Color.fromRGBO(94, 16, 83, 1)
              : const Color.fromRGBO(68, 70, 75, 1),
        )
            : Image.asset(
          "assets/images/heart_icon.png",
          width: 25,
          height: 25,
          color: Colors.black,
        ),
      ),
    );
  }
}
