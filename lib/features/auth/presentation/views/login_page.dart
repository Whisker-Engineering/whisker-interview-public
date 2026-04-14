import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:whisker_interview/features/auth/presentation/widgets/login_form.dart';
import 'package:whisker_interview/features/auth/presentation/widgets/login_header.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: context.colors.surface3,
      body: const SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Gap(60),
                LoginHeader(),
                Gap(48),
                LoginForm(),
                Gap(40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
