import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-008] Build the Vet All Patients (All Pets) Screen
///
/// Requirements:
/// - Display ALL pets across all customers in a scrollable list
/// - Each card shows: pet avatar, name, "Customer: [customer name]" as a
///   tappable blue link, breed, environment, gender, age, last visit date,
///   trailing chevron
/// - Tapping the customer name link navigates to VetCustomerDetailPage
/// - Tapping the pet card navigates to VetPetDetailsPage
/// - FAB (+) button in bottom right (non-functional placeholder is OK)
/// - Use [context.colors] and [context.textStyles] for theming
///
/// Data:
/// - Create @riverpod provider using PetRepository.getAllPets
/// - You'll need customer names: consider a provider that joins pet + customer
/// - Handle loading/error/data states
///
/// Reusability:
/// - Consider extending PetCard from VR-001 with an optional customer name
///   field rather than building a separate widget
///
/// Navigation:
/// - Pet tap: GoRouter named route RouteNames.vetPetDetails
/// - Customer link tap: GoRouter named route RouteNames.vetCustomerDetail
///
/// Reference:
/// - See Figma: Vet Perspective > All Patients screen
class VetAllPatientsPage extends ConsumerWidget {
  const VetAllPatientsPage({super.key});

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
              Icon(Icons.list_alt, size: 64, color: context.colors.text3),
              const SizedBox(height: 16),
              Text(
                'TODO: Build All Patients Screen',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'See VR-008 in JIRA_TICKETS.md for requirements',
                style: context.textStyles.body1,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: context.colors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
