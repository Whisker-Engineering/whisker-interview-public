import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-002] Build the Customer Pet Details Screen
///
/// Requirements:
/// - Display pet info section: avatar, name (large), breed, birthday,
///   age (calculated), gender, environment
/// - Display "Vet History" section with a list of visit cards
/// - Each visit card shows: title (e.g. "Yearly Checkup"), visit date, chevron
/// - Tapping a visit navigates to CustomerCheckupPage with visitId
/// - "Show More" link at bottom of visit list for pagination
/// - Back button navigates to pets list
/// - Use [context.colors] and [context.textStyles] for theming
///
/// Data:
/// - Create @riverpod providers for:
///   1. Pet details (PetRepository.getPetById)
///   2. Visit history (VetVisitRepository.getVisitsByPet)
/// - Handle loading/error/data states
///
/// Reusability:
/// - Consider creating a shared PetInfoSection widget (used by vet flow too)
/// - Consider creating a shared VisitCard widget (used by vet flow too)
///
/// Reference:
/// - See Figma: Customer Perspective > Pet Details screen
class CustomerPetDetailsPage extends ConsumerWidget {
  const CustomerPetDetailsPage({required this.petId, super.key});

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
                'TODO: Build Pet Details Screen',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Pet ID: $petId\nSee VR-002 in JIRA_TICKETS.md',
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
