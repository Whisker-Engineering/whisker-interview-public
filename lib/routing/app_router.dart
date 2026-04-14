import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:whisker_interview/features/auth/auth.dart';
import 'package:whisker_interview/features/customer/presentation/views/customer_checkup_page.dart';
import 'package:whisker_interview/features/customer/presentation/views/customer_pet_details_page.dart';
import 'package:whisker_interview/features/customer/presentation/views/customer_pets_page.dart';
import 'package:whisker_interview/features/customer/presentation/views/customer_shell.dart';
import 'package:whisker_interview/features/shared/widgets/account_page.dart';
import 'package:whisker_interview/features/shared/widgets/placeholder_page.dart';
import 'package:whisker_interview/features/vet/presentation/views/vet_all_patients_page.dart';
import 'package:whisker_interview/features/vet/presentation/views/vet_checkup_page.dart';
import 'package:whisker_interview/features/vet/presentation/views/vet_customer_detail_page.dart';
import 'package:whisker_interview/features/vet/presentation/views/vet_patients_page.dart';
import 'package:whisker_interview/features/vet/presentation/views/vet_pet_details_page.dart';
import 'package:whisker_interview/features/vet/presentation/views/vet_shell.dart';
import 'package:whisker_interview/routing/route_names.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuthenticated = authState is AuthStateAuthenticated;
      final isOnLogin = state.uri.path == '/login';

      if (!isAuthenticated && !isOnLogin) return '/login';
      if (isAuthenticated && isOnLogin) {
        return switch (authState.user.role) {
          UserRole.customer => '/customer/pets',
          UserRole.vet => '/vet/patients',
        };
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        name: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),

      // ── Customer Shell ──────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            CustomerShell(navigationShell: navigationShell),
        branches: [
          // Tab 0: Pets (Home)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/pets',
                name: RouteNames.customerPets,
                builder: (context, state) => const CustomerPetsPage(),
                routes: [
                  GoRoute(
                    path: ':petId',
                    name: RouteNames.customerPetDetails,
                    builder: (context, state) => CustomerPetDetailsPage(
                      petId: state.pathParameters['petId']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'checkup/:visitId',
                        name: RouteNames.customerCheckup,
                        builder: (context, state) => CustomerCheckupPage(
                          visitId: state.pathParameters['visitId']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Tab 1: Pets (duplicate tab for bottom nav "Pets")
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/my-pets',
                builder: (context, state) => const CustomerPetsPage(),
              ),
            ],
          ),

          // Tab 2: Account
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer/account',
                name: RouteNames.customerAccount,
                builder: (context, state) => const AccountPage(),
              ),
            ],
          ),
        ],
      ),

      // ── Vet Shell ───────────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            VetShell(navigationShell: navigationShell),
        branches: [
          // Tab 0: Home (Patients)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vet/patients',
                name: RouteNames.vetPatients,
                builder: (context, state) => const VetPatientsPage(),
                routes: [
                  GoRoute(
                    path: ':customerId',
                    name: RouteNames.vetCustomerDetail,
                    builder: (context, state) => VetCustomerDetailPage(
                      customerId: state.pathParameters['customerId']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'pet/:petId',
                        name: RouteNames.vetPetDetails,
                        builder: (context, state) => VetPetDetailsPage(
                          petId: state.pathParameters['petId']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'checkup/:visitId',
                            name: RouteNames.vetCheckup,
                            builder: (context, state) => VetCheckupPage(
                              visitId: state.pathParameters['visitId']!,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Tab 1: Analytics
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vet/analytics',
                name: RouteNames.vetAnalytics,
                builder: (context, state) =>
                    const PlaceholderPage(title: 'Analytics'),
              ),
            ],
          ),

          // Tab 2: All Patients (All Pets)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vet/all-patients',
                name: RouteNames.vetAllPatients,
                builder: (context, state) => const VetAllPatientsPage(),
              ),
            ],
          ),

          // Tab 3: Account
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vet/account',
                name: RouteNames.vetAccount,
                builder: (context, state) => const AccountPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
