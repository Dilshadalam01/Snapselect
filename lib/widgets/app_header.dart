import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final VoidCallback? onClose;

  const AppHeader({
    super.key,
    required this.title,
    this.trailing,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            if (onClose != null) {
              onClose!();
              return;
            }

            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('You are at home screen'),
                ),
              );
            }
          },
        ),

        Expanded(
          child: Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
          ),
        ),

        trailing ?? const SizedBox(width: 48),
      ],
    );

  }
}
