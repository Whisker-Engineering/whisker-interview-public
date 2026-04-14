import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-007] Build the Vet Yearly Checkup Screen
///
/// Requirements:
/// - Same as Customer Checkup (VR-003) PLUS these vet-specific fields:
///   - Pet: [pet name] (at the top)
///   - Customer: [customer name]
///   - Bill: Paid / Unpaid / Pending (with color indicator)
/// - All other fields: Date, Heart Rate, Weight, Vaccinations, Documents
///
/// Reusability:
/// - This is a KEY reusability assessment point
/// - If you built CheckupDetailView for VR-003, extend it to accept
///   optional vet-specific fields rather than duplicating the entire screen
/// - Consider a parameter like `showVetFields: true` or composition
///
/// Data:
/// - Create @riverpod provider using VetVisitRepository.getVisitById
/// - May also need pet and customer data for the header fields
/// - Handle loading/error/data states
///
/// Reference:
/// - See Figma: Vet Perspective > Yearly Checkup screen
/// - Compare with Customer Perspective > Yearly Checkup for differences
class VetCheckupPage extends ConsumerWidget {
  const VetCheckupPage({required this.visitId, super.key});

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
                'TODO: Build Vet Checkup Screen',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Visit ID: $visitId\nSee VR-007 in JIRA_TICKETS.md',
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
