import 'package:flutter/material.dart';
import 'package:splitsmart/theme/app_theme.dart';

class MemberAvatar extends StatelessWidget {

  const MemberAvatar({
    Key? key,
    required this.name,
    this.radius = 20,
    this.backgroundColor,
    this.textColor,
  }) : super(key: key);
  final String name;
  final double radius;
  final Color? backgroundColor;
  final Color? textColor;

  String getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return (parts[0][0] + parts[1][0]).toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  Color _getBackgroundColor(String name) {
    if (backgroundColor != null) return backgroundColor!;

    final colors = [
      const Color(0xFF6366F1),
      const Color(0xFF8B5CF6),
      const Color(0xFFC084FC),
      const Color(0xFFF43F5E),
      const Color(0xFFFB7185),
      const Color(0xFFFCA5A5),
      const Color(0xFFFBBF24),
      const Color(0xFFA3E635),
      const Color(0xFF4ADE80),
      const Color(0xFF22D3EE),
      const Color(0xFF06B6D4),
      const Color(0xFF0EA5E9),
    ];

    final hash = name.hashCode;
    return colors[hash % colors.length];
  }

  @override
  Widget build(BuildContext context) => Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _getBackgroundColor(name),
      ),
      child: Center(
        child: Text(
          getInitials(name),
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: radius * 0.8,
          ),
        ),
      ),
    );
}
