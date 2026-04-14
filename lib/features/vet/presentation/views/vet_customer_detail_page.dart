import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-005] Build the Vet Customer Detail Screen
///
/// Requirements:
/// - Display customer info: name (large), last visit date, birthday
/// - "Pets" section: list of pet cards for this customer
///   (reuse PetCard widget from VR-001 if built)
/// - "Customer History" section: recent vet visits across all their pets
///   Each entry shows: visit title, pet name + avatar, date
/// - Tapping a pet card navigates to VetPetDetailsPage
/// - Use [context.colors] and [context.textStyles] for theming
///
/// Data:
/// - Create @riverpod providers for:
///   1. Customer details (CustomerRepository.getCustomerById)
///   2. Customer's pets (PetRepository.getPetsByCustomer)
///   3. Customer's visit history (VetVisitRepository.getVisitsByCustomer)
/// - Handle loading/error/data states
///
/// Navigation:
/// - GoRouter named route: RouteNames.vetPetDetails
/// - Pass petId as path parameter
///
/// Reference:
/// - See Figma: Vet Perspective > Customer Detail screen
class VetCustomerDetailPage extends ConsumerWidget {
  const VetCustomerDetailPage({required this.customerId, super.key});

  final String customerId;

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
              Icon(Icons.person_outline, size: 64, color: context.colors.text3),
              const SizedBox(height: 16),
              Text(
                'TODO: Build Customer Detail Screen',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Customer ID: $customerId\nSee VR-005 in JIRA_TICKETS.md',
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
