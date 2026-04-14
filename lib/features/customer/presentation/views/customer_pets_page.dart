import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

/// TODO: [VR-001] Build the Customer Pets List Screen
///
/// Requirements:
/// - Display a scrollable list of pet cards for the logged-in customer
/// - Each card shows: avatar (CircleAvatar with placeholder icon), name,
///   breed, environment (Indoor/Outdoor), gender (Male/Female), age in years,
///   last visit date, and a trailing chevron
/// - Tapping a card navigates to CustomerPetDetailsPage with the pet's ID
/// - FAB (+) button in bottom right corner (non-functional placeholder is OK)
/// - Use [context.colors] and [context.textStyles] for theming
/// - Create a reusable PetCard widget in ../widgets/
///
/// Data:
/// - Create a @riverpod provider that uses [PetRepository.getPetsByCustomer]
/// - Wire up [MockPetRepository] via a provider override or direct instantiation
/// - Handle loading, error, and data states using AsyncValue.when()
///
/// Navigation:
/// - GoRouter named route: RouteNames.customerPetDetails
/// - Pass petId as a path parameter
///
/// Reference:
/// - See [LoginPage] for widget/provider patterns
/// - See [MockData] for available test data
/// - See Figma: Customer Perspective > My Pets screen
class CustomerPetsPage extends ConsumerWidget {
  const CustomerPetsPage({super.key});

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
              Icon(Icons.pets, size: 64, color: context.colors.text3),
              const SizedBox(height: 16),
              Text(
                'TODO: Build Customer Pets List',
                style: context.textStyles.header2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'See VR-001 in JIRA_TICKETS.md for requirements',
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
