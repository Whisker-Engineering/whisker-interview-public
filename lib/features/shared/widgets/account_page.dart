import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:whisker_interview/features/auth/auth.dart';
import 'package:whisker_interview/features/shared/widgets/profile_section.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = switch (authState) {
      AuthStateAuthenticated(:final user) => user,
      _ => null,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.account_circle, size: 80, color: context.colors.text3),
              const Gap(16),
              if (user != null) ...[
                Text(user.name, style: context.textStyles.header1),
                const Gap(4),
                Text(user.email, style: context.textStyles.body1),
                const Gap(4),
                Text(
                  user.role.displayName,
                  style: context.textStyles.subheader2.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              ],
              const Gap(24),
              const Divider(),
              const Gap(16),
              const SizedBox(
                width: double.infinity,
                child: ProfileSection(),
              ),
              const Gap(24),
              const Divider(),
              const Gap(16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () =>
                      ref.read(authProvider.notifier).logout(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.colors.error,
                    side: BorderSide(color: context.colors.error),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text('Log Out'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
