import 'package:flutter/material.dart';

class ProgressWidget extends StatelessWidget {
  final bool visible;

  const ProgressWidget({
    super.key,
    required this.visible,
  });

  @override
  Widget build(BuildContext context) {

    if (!visible) {
      return const SizedBox();
    }

    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: LinearProgressIndicator(),
    );
  }
}