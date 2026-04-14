import 'package:flutter/material.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          '$title - Coming Soon',
          style: context.textStyles.header2,
        ),
      ),
    );
  }
}
