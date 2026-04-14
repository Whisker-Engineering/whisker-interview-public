import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.pets,
          size: 64,
          color: context.colors.text1,
        ),
        const Gap(16),
        Text(
          'Welcome to\nVet Records',
          textAlign: TextAlign.center,
          style: context.textStyles.title,
        ),
      ],
    );
  }
}
