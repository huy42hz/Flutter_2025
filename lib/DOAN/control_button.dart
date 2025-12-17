import 'package:flutter/material.dart';

// Widget Nút Điều Khiển Tùy chỉnh (Minimalist Style)
class CustomControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;
  final bool enabled;

  const CustomControlButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    required this.iconColor,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final actualBackgroundColor = enabled
        ? backgroundColor
        : Colors.grey.shade300;
    final actualIconColor = enabled ? iconColor : Colors.grey.shade500;
    final actualOnPressed = enabled ? onPressed : () {};

    return Column(
      children: [
        InkWell(
          onTap: actualOnPressed,
          borderRadius: BorderRadius.circular(50),
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: actualBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: actualIconColor.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: actualIconColor, size: 30),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: actualIconColor.withOpacity(0.8),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}