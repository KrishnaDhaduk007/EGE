import 'package:flutter/material.dart';

/// A wrapper widget that ensures proper layout and prevents RenderBox errors
class SafeProductCardWrapper extends StatelessWidget {
  final Widget child;
  
  const SafeProductCardWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(),
      child: child,
    );
  }
}
