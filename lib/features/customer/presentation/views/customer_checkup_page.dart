import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-003] Build the Customer Yearly Checkup Screen
///
/// Requirements:
/// - Display visit details: Date, Heart Rate, Weight
/// - Vaccinations section: checklist with checkmarks for administered vaccines
/// - Documents section: grid of document image thumbnails
/// - Back button navigates to pet details
/// - Use [context.colors] and [context.textStyles] for theming
///
/// Data:
/// - Create @riverpod provider using VetVisitRepository.getVisitById
/// - Handle loading/error/data states
///
/// Reusability:
/// - Consider creating a shared CheckupDetailView widget
/// - The vet flow has the same screen with additional fields (pet name,
///   customer name, bill status) - design for reuse
/// - Create reusable VaccinationChecklistItem and DocumentThumbnail widgets
///
/// Reference:
/// - See Figma: Customer Perspective > Yearly Checkup screen
class CustomerCheckupPage extends ConsumerWidget {
  const CustomerCheckupPage({required this.visitId, super.key});

  final String visitId;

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
              Icon(
                Icons.medical_services_outlined,
                size: 64,
                color: context.colors.text3,
              ),
              const SizedBox(height: 16),
              Text(
                'TODO: Build Yearly Checkup Screen',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Visit ID: $visitId\nSee VR-003 in JIRA_TICKETS.md',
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
