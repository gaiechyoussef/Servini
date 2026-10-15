import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/hr/domain/available_role_entity.dart';
import 'package:srp/app/features/hr/domain/staff_profile_entity.dart';
import 'package:srp/app/features/hr/domain/staff_review_entity.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_staff/hr_staff_event.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_staff/hr_staff_state.dart';

class HrStaffBloc extends Bloc<HrStaffEvent, HrStaffState> {
  HrStaffBloc() : super(HrStaffInitial()) {
    on<LoadHrStaff>(_onLoadHrStaff);
  }

  final List<AvailableRoleEntity> availableRoles = [
    AvailableRoleEntity(roleName: 'All staff', availableStaffsByRole: 22),
    AvailableRoleEntity(roleName: 'Waiter', availableStaffsByRole: 4),
    AvailableRoleEntity(roleName: 'Server', availableStaffsByRole: 7),
    AvailableRoleEntity(roleName: 'Room service', availableStaffsByRole: 8),
    AvailableRoleEntity(roleName: 'Receptionist', availableStaffsByRole: 3),
  ];
  List<StaffReviewEntity> staffReviews = [
    // Reviews from screenshot
    StaffReviewEntity(
      name: "Ahmed",
      reviewDate: "22 JAN 2025",
      reviewComment:
          "Le serveur était très professionnel, souriant et à l'écoute. Il a su parfaitement nous conseiller sur les plats. Un vrai plaisir!",
      ratingNumber: 4,
    ),
    StaffReviewEntity(
      name: "Myriam",
      reviewDate: "23 JAN 2025",
      reviewComment:
          "Le serveur était froid et peu accueillant. On avait l'impression de déranger à chaque question.",
      ratingNumber: 1,
    ),

    // Additional sample reviews
    StaffReviewEntity(
      name: "Sophie",
      reviewDate: "20 JAN 2025",
      reviewComment:
          "Service impeccable! Le personnel était attentif et très aimable. Les recommandations étaient excellentes.",
      ratingNumber: 5,
    ),
    StaffReviewEntity(
      name: "Karim",
      reviewDate: "19 JAN 2025",
      reviewComment:
          "Bon service dans l'ensemble, mais un peu lent pendant les heures de pointe.",
      ratingNumber: 3,
    ),
    StaffReviewEntity(
      name: "Fatima",
      reviewDate: "18 JAN 2025",
      reviewComment:
          "Personnel très sympathique et professionnel. Ils ont bien géré notre grande table.",
      ratingNumber: 5,
    ),
    StaffReviewEntity(
      name: "Laurent",
      reviewDate: "17 JAN 2025",
      reviewComment:
          "Service correct mais manque un peu de chaleur. Les serveurs semblaient pressés.",
      ratingNumber: 3,
    ),
    StaffReviewEntity(
      name: "Amina",
      reviewDate: "16 JAN 2025",
      reviewComment:
          "Excellente expérience! Le serveur a pris le temps de nous expliquer chaque plat. Très agréable.",
      ratingNumber: 5,
    ),
    StaffReviewEntity(
      name: "Marc",
      reviewDate: "15 JAN 2025",
      reviewComment:
          "Service moyen. Le serveur a oublié une partie de notre commande.",
      ratingNumber: 2,
    ),
    StaffReviewEntity(
      name: "Leila",
      reviewDate: "14 JAN 2025",
      reviewComment:
          "Personnel accueillant et souriant. Ils ont su accommoder nos demandes spéciales.",
      ratingNumber: 4,
    ),
    StaffReviewEntity(
      name: "Thomas",
      reviewDate: "13 JAN 2025",
      reviewComment:
          "Service rapide et efficace. Le personnel connaît bien le menu.",
      ratingNumber: 4,
    ),
  ];
  final List<StaffProfileEntity> staffList = [
    StaffProfileEntity(
      staffName: 'Wassef Hassine',
      role: 'Waiter',
      note: 3,
      emailAddress: 'hassinewassef@gmail.com',
      address: 'Sayada City',
      phoneNumber: '+216 53252928',
    ),
    StaffProfileEntity(
      staffName: 'Ahmed Hassine',
      role: 'Manager',
      note: 5,
      emailAddress: 'ahm.hssin@gmail.com',
      address: 'Sayada City',
      phoneNumber: '+216 54523874',
    ),
    StaffProfileEntity(
      staffName: 'Hani Hassine',
      role: 'Waiter',
      note: 1,
      emailAddress: 'hanihassine@gmail.com',
      address: 'Sayada City',
      phoneNumber: '+216 12345678',
    ),
    StaffProfileEntity(
      staffName: 'Wahbi Hassine',
      role: 'Chef',
      note: 5,
      emailAddress: 'wahbihassine@gmail.com',
      address: 'Sayada City',
      phoneNumber: '+216 55399399',
    ),
    StaffProfileEntity(
      staffName: 'Houssed Eddine Hassine',
      role: 'Chef',
      note: 4,
      emailAddress: 'houssemeddinehassine@gmail.com',
      address: 'Sayada City',
      phoneNumber: '+216 55888222',
    ),
    StaffProfileEntity(
      staffName: 'Feker Hassine',
      role: 'Chef',
      note: 5,
      emailAddress: 'fekerhassine@gmail.com',
      address: 'Sayada City',
      phoneNumber: '+216 55333978',
    ),
  ];

  void _onLoadHrStaff(LoadHrStaff event, Emitter<HrStaffState> emit) {
    emit(HrStaffLoaded(availableRoles));
  }
}
