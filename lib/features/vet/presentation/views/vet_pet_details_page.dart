import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-006] Build the Vet Pet Details Screen
///
/// Requirements:
/// - Same layout as Customer Pet Details (VR-002) — consider reusing widgets
/// - Display pet info section: avatar, name, breed, birthday, age, gender,
///   environment
/// - Display "Vet History" section with visit cards
/// - Tapping a visit navigates to VetCheckupPage (not CustomerCheckupPage)
/// - "Show More" for visit history
///
/// Reusability:
/// - If you built PetInfoSection and VisitCard for VR-002, reuse them here
/// - The only difference is the navigation target (vet checkup vs customer)
///
/// Data:
/// - Same providers as VR-002 or reuse them
///
/// Reference:
/// - See Figma: Vet Perspective > Pet Details screen
class VetPetDetailsPage extends ConsumerWidget {
  const VetPetDetailsPage({required this.petId, super.key});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Icon(Icons.pets, color: context.colors.text1),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, size: 64, color: context.colors.text3),
              const SizedBox(height: 16),
              Text(
                'TODO: Build Vet Pet Details Screen',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Pet ID: $petId\nSee VR-006 in JIRA_TICKETS.md',
                style: context.textStyles.body1,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
