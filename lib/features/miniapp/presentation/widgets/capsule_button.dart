import 'package:flutter/material.dart';

class CapsuleButton extends StatelessWidget {
  final VoidCallback onMoreTap;
  final VoidCallback onCloseTap;

  const CapsuleButton({
    super.key,
    required this.onMoreTap,
    required this.onCloseTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3), width: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: onMoreTap,
            child: const Icon(Icons.more_horiz, size: 20, color: Colors.black87),
          ),
          Container(width: 0.5, height: 18, color: Colors.grey.withValues(alpha: 0.5)),
          InkWell(
            onTap: onCloseTap,
            child: const Icon(Icons.close, size: 20, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
