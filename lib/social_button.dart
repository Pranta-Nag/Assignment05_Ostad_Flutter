import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.bgColor,
  });

  final IconData icon;
  final String label;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        Container(
          height: size.width * 0.10,
          width: size.width * 0.10,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: size.width * 0.08,
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Text(
          label,
          style: TextStyle(
            fontSize: size.width * 0.025,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}