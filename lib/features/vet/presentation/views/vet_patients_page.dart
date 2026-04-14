import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-004] Build the Vet Patients (Customers) List Screen
///
/// Requirements:
/// - Display a scrollable list of customer cards
/// - Each card shows: customer name, small circular pet avatar thumbnails,
///   and a trailing chevron
/// - Tapping a card navigates to VetCustomerDetailPage with customerId
/// - FAB (+) button in bottom right (non-functional placeholder is OK)
/// - Use [context.colors] and [context.textStyles] for theming
///
/// Data:
/// - Create a @riverpod provider using CustomerRepository.getCustomers
/// - For pet avatars, you may need to also fetch pets per customer
/// - Wire up MockCustomerRepository and MockPetRepository
/// - Handle loading/error/data states
///
/// Navigation:
/// - GoRouter named route: RouteNames.vetCustomerDetail
/// - Pass customerId as path parameter
///
/// Reference:
/// - See Figma: Vet Perspective > Patients screen
class VetPatientsPage extends ConsumerWidget {
  const VetPatientsPage({super.key});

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
              Icon(Icons.people_outline, size: 64, color: context.colors.text3),
              const SizedBox(height: 16),
              Text(
                'TODO: Build Vet Patients List',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'See VR-004 in JIRA_TICKETS.md for requirements',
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
