import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  final String asset;
  final double size;
  const AvatarWidget({super.key, required this.asset, this.size = 72});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue.shade100,
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(asset, fit: BoxFit.contain),
      ),
    );
  }
}
