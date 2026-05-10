import 'package:flutter/material.dart';

class DisplayCard extends StatelessWidget {
  const DisplayCard({
    super.key,
    required this.cardBGColor,
    required this.titleTextColor,
    required this.titleText,
    required this.subTitleText,
    this.skillText,
    required this.iconBoxColor,
    required this.leadingIcon,
  });

  final Color cardBGColor;
  final Color titleTextColor;
  final String titleText;
  final String subTitleText;
  final String? skillText;
  final Color iconBoxColor;
  final IconData leadingIcon;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
        bottom: size.height * 0.02,
      ),
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: cardBGColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(size.width * 0.03),
            decoration: BoxDecoration(
              color: iconBoxColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              leadingIcon,
              color: Colors.white,
              size: size.width * 0.04,
            ),
          ),
          SizedBox(width: size.width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleText,
                  style: TextStyle(
                    fontSize: size.width * 0.030,
                    fontWeight: FontWeight.bold,
                    color: titleTextColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subTitleText,
                  style: TextStyle(
                    fontSize: size.width * 0.030,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}