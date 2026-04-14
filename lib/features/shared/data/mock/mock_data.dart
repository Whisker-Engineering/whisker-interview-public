import 'package:whisker_interview/features/auth/data/models/user.codegen.dart';
import 'package:whisker_interview/features/auth/data/models/user_role.dart';
import 'package:whisker_interview/features/shared/data/models/customer.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/document_model.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/pet.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/vaccination.codegen.dart';
import 'package:whisker_interview/features/shared/data/models/vet_visit.codegen.dart';

abstract final class MockData {
  // ── Users ──────────────────────────────────────────────────────────────

  static const customerUser = User(
    id: 'u1',
    email: 'customer@vet.com',
    name: 'John Doe',
    role: UserRole.customer,
  );

  static const vetUser = User(
    id: 'u2',
    email: 'vet@vet.com',
    name: 'Dr. Smith',
    role: UserRole.vet,
  );

  // ── Customers ──────────────────────────────────────────────────────────

  static final customerJohnDoe = Customer(
    id: 'c1',
    name: 'John Doe',
    email: 'john.doe@email.com',
    petIds: const ['p1', 'p2', 'p3'],
    lastVisitDate: DateTime(2025, 10, 1),
    birthday: DateTime(1990, 1, 1),
  );

  static final customerTaylorMeyers = Customer(
    id: 'c2',
    name: 'Taylor Meyers',
    email: 'taylor.meyers@email.com',
    petIds: const ['p4'],
    lastVisitDate: DateTime(2025, 9, 15),
    birthday: DateTime(1985, 6, 15),
  );

  static final customerSamCatman = Customer(
    id: 'c3',
    name: 'Sam Catman',
    email: 'sam.catman@email.com',
    petIds: const ['p5', 'p6'],
    lastVisitDate: DateTime(2025, 8, 20),
    birthday: DateTime(1992, 3, 22),
  );

  static final customers = [
    customerJohnDoe,
    customerTaylorMeyers,
    customerSamCatman,
  ];

  // ── Pets ────────────────────────────────────────────────────────────────

  static final petScout = Pet(
    id: 'p1',
    name: 'Scout',
    breed: 'Bombay',
    environment: PetEnvironment.indoor,
    gender: PetGender.male,
    birthday: DateTime(2023, 1, 1),
    customerId: 'c1',
    lastVisitDate: DateTime(2025, 10, 1),
  );

  static final petTofu = Pet(
    id: 'p2',
    name: 'Tofu',
    breed: 'Siamese',
    environment: PetEnvironment.indoor,
    gender: PetGender.male,
    birthday: DateTime(2021, 5, 12),
    customerId: 'c1',
    lastVisitDate: DateTime(2025, 10, 1),
  );

  static final petLuna = Pet(
    id: 'p3',
    name: 'Luna',
    breed: 'Maine Coon',
    environment: PetEnvironment.indoor,
    gender: PetGender.female,
    birthday: DateTime(2024, 3, 15),
    customerId: 'c1',
    lastVisitDate: DateTime(2025, 10, 1),
  );

  static final petHappy = Pet(
    id: 'p4',
    name: 'Happy',
    breed: 'Persian',
    environment: PetEnvironment.indoor,
    gender: PetGender.female,
    birthday: DateTime(2024, 7, 10),
    customerId: 'c2',
    lastVisitDate: DateTime(2025, 9, 15),
  );

  static final petPretty = Pet(
    id: 'p5',
    name: 'Pretty',
    breed: 'Ragdoll',
    environment: PetEnvironment.indoor,
    gender: PetGender.female,
    birthday: DateTime(2022, 11, 3),
    customerId: 'c3',
    lastVisitDate: DateTime(2025, 8, 20),
  );

  static final petBuddy = Pet(
    id: 'p6',
    name: 'Buddy',
    breed: 'British Shorthair',
    environment: PetEnvironment.outdoor,
    gender: PetGender.male,
    birthday: DateTime(2020, 2, 28),
    customerId: 'c3',
    lastVisitDate: DateTime(2025, 8, 20),
  );

  static final allPets = [
    petScout,
    petTofu,
    petLuna,
    petHappy,
    petPretty,
    petBuddy,
  ];

  // ── Vaccinations ────────────────────────────────────────────────────────

  static const vaccinationPanleukopenia = Vaccination(
    id: 'vac1',
    name: 'Feline panleukopenia virus',
    administered: true,
  );

  static const vaccinationLeukemia = Vaccination(
    id: 'vac2',
    name: 'Feline leukemia virus (FeLV)',
    administered: true,
  );

  static const vaccinationCalicivirus = Vaccination(
    id: 'vac3',
    name: 'Feline caliciviruses',
    administered: true,
  );

  static const standardVaccinations = [
    vaccinationPanleukopenia,
    vaccinationLeukemia,
    vaccinationCalicivirus,
  ];

  // ── Documents ───────────────────────────────────────────────────────────

  static const document1 = DocumentModel(
    id: 'doc1',
    title: 'Lab Results',
    imageUrl: 'https://placehold.co/150x200/e8e8e8/999999?text=Doc+1',
  );

  static const document2 = DocumentModel(
    id: 'doc2',
    title: 'X-Ray',
    imageUrl: 'https://placehold.co/150x200/e8e8e8/999999?text=Doc+2',
  );

  static const standardDocuments = [document1, document2];

  // ── Vet Visits ──────────────────────────────────────────────────────────

  static final visitScoutYearlyCheckup = VetVisit(
    id: 'v1',
    petId: 'p1',
    customerId: 'c1',
    title: 'Yearly Checkup',
    date: DateTime(2025, 10, 1),
    heartRate: 150,
    weight: 12.2,
    vaccinations: standardVaccinations,
    documents: standardDocuments,
    billStatus: BillStatus.paid,
  );

  static final visitScoutVaccine = VetVisit(
    id: 'v2',
    petId: 'p1',
    customerId: 'c1',
    title: 'Vaccine Visit',
    date: DateTime(2024, 8, 1),
    vaccinations: standardVaccinations,
    billStatus: BillStatus.paid,
  );

  static final visitScoutPrevCheckup = VetVisit(
    id: 'v3',
    petId: 'p1',
    customerId: 'c1',
    title: 'Yearly Checkup',
    date: DateTime(2024, 10, 1),
    heartRate: 145,
    weight: 11.8,
    vaccinations: standardVaccinations,
    documents: standardDocuments,
    billStatus: BillStatus.paid,
  );

  static final visitTofuCheckup = VetVisit(
    id: 'v4',
    petId: 'p2',
    customerId: 'c1',
    title: 'Yearly Checkup',
    date: DateTime(2025, 9, 15),
    heartRate: 140,
    weight: 10.5,
    vaccinations: standardVaccinations,
    billStatus: BillStatus.unpaid,
  );

  static final visitLunaCheckup = VetVisit(
    id: 'v5',
    petId: 'p3',
    customerId: 'c1',
    title: 'Yearly Checkup',
    date: DateTime(2025, 10, 1),
    heartRate: 155,
    weight: 8.3,
    vaccinations: standardVaccinations,
    billStatus: BillStatus.paid,
  );

  static final visitHappyCheckup = VetVisit(
    id: 'v6',
    petId: 'p4',
    customerId: 'c2',
    title: 'Yearly Checkup',
    date: DateTime(2025, 9, 15),
    heartRate: 148,
    weight: 9.1,
    vaccinations: standardVaccinations,
    billStatus: BillStatus.pending,
  );

  static final allVisits = [
    visitScoutYearlyCheckup,
    visitScoutVaccine,
    visitScoutPrevCheckup,
    visitTofuCheckup,
    visitLunaCheckup,
    visitHappyCheckup,
  ];
}
