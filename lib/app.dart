import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/routing/app_router.dart';
import 'package:whisker_interview/theme/vet_records_theme.dart';

class VetRecordsApp extends ConsumerWidget {
  const VetRecordsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Vet Records',
      debugShowCheckedModeBanner: false,
      theme: VetRecordsTheme.light(),
      routerConfig: router,
    );
  }
}
