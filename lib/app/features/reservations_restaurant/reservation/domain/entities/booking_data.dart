import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

final bookingsList = [
  // AVRIL 2026 (à partir du 20)

// 1 - 20 Avril 2026 - acceptedPaid - With alcohol - Main room - Romantic dinner
  Booking(
    name: 'Mohsen Ben Abdallah',
    time: '09:30 PM',
    phone: 98765432,
    status: ReservationStatus.acceptedPaid.getStatusText(),
    current: 2,
    total: 2,
    statusColor: ReservationStatus.acceptedPaid.getStatusColor(),
    statusIconCard: ReservationStatus.acceptedPaid.getStatusIconCard(),
    date: DateTime(2026, 4, 20, 21, 30),
    consumerProfile: 'With alcohol',
    area: 'Main room',
    occasion: 'Romantic dinner',
    specialRequest: 'Bougies et musique douce',
    participants: ['Mohsen', 'Leïla'],
    tableNumber: 'T-04',
    numberOfGuests: 2,
  ),

// 2 - 21 Avril 2026 - acceptedPaid - Without alcohol - Open space - Birthday
  Booking(
    name: 'Leïla Chaabani',
    time: '08:00 PM',
    phone: 71234567,
    status: ReservationStatus.acceptedPaid.getStatusText(),
    current: 6,
    total: 6,
    statusColor: ReservationStatus.acceptedPaid.getStatusColor(),
    statusIconCard: ReservationStatus.acceptedPaid.getStatusIconCard(),
    date: DateTime(2026, 4, 20, 21, 30),
    consumerProfile: 'Without alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Gâteau anniversaire au chocolat',
    participants: ['Leïla', 'Nadia', 'Sonia', 'Mehdi', 'Hichem', 'Foued'],
    tableNumber: 'T-12',
    numberOfGuests: 6,
  ),

// 3 - 22 Avril 2026 - pending - Without alcohol - Main room - Family dinner
  Booking(
    name: 'Hédi Trabelsi',
    time: '07:30 PM',
    phone: 23456789,
    status: ReservationStatus.pending.getStatusText(),
    current: 4,
    total: 4,
    statusColor: ReservationStatus.pending.getStatusColor(),
    statusIconCard: ReservationStatus.pending.getStatusIconCard(),
    date: DateTime(2026, 4, 20, 21, 30),
    consumerProfile: 'Without alcohol',
    area: 'Main room',
    occasion: 'Family dinner',
    specialRequest: 'Chaise bébé',
    participants: ['Hédi', 'Mariem', 'Yassine', 'Lina'],
    tableNumber: 'T-09',
    numberOfGuests: 4,
  ),

// 4 - 23 Avril 2026 - pending - With alcohol - Open space - Birthday
  Booking(
    name: 'Sana Mzoughi',
    time: '09:00 PM',
    phone: 99887766,
    status: ReservationStatus.pending.getStatusText(),
    current: 8,
    total: 8,
    statusColor: ReservationStatus.pending.getStatusColor(),
    statusIconCard: ReservationStatus.pending.getStatusIconCard(),
    date: DateTime(2026, 4, 20, 21, 30),
    consumerProfile: 'With alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Bar ouvert pour les invités',
    participants: [
      'Sana',
      'Ahlem',
      'Mona',
      'Nabil',
      'Fouad',
      'Rami',
      'Slim',
      'Khaled'
    ],
    tableNumber: 'T-20',
    numberOfGuests: 8,
  ),

// 5 - 24 Avril 2026 - awaitingPayment - With alcohol - Main room - Romantic dinner
  Booking(
    name: 'Faten Belhassen',
    time: '08:00 PM',
    phone: 33221144,
    status: ReservationStatus.awaitingPayment.getStatusText(),
    current: 2,
    total: 2,
    statusColor: ReservationStatus.awaitingPayment.getStatusColor(),
    statusIconCard: ReservationStatus.awaitingPayment.getStatusIconCard(),
    date: DateTime(2026, 4, 20, 21, 30),
    consumerProfile: 'With alcohol',
    area: 'Main room',
    occasion: 'Romantic dinner',
    specialRequest: 'Vin rouge de qualité',
    participants: ['Faten', 'Mehdi'],
    tableNumber: 'T-05',
    numberOfGuests: 2,
  ),

// 6 - 25 Avril 2026 - awaitingPayment - Without alcohol - Main room - Family dinner
  Booking(
    name: 'Chokri Bannour',
    time: '06:30 PM',
    phone: 77889900,
    status: ReservationStatus.awaitingPayment.getStatusText(),
    current: 5,
    total: 5,
    statusColor: ReservationStatus.awaitingPayment.getStatusColor(),
    statusIconCard: ReservationStatus.awaitingPayment.getStatusIconCard(),
    date: DateTime(2026, 4, 21, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Main room',
    occasion: 'Family dinner',
    specialRequest: 'Menu halal',
    participants: ['Chokri', 'Sabrine', 'Ahmed', 'Nour', 'Adam'],
    tableNumber: 'T-11',
    numberOfGuests: 5,
  ),

// 7 - 26 Avril 2026 - checkedIn - With alcohol - Main room - Romantic dinner
  Booking(
    name: 'Sofien Bouraoui',
    time: '08:15 PM',
    phone: 15975346,
    status: ReservationStatus.checkedIn.getStatusText(),
    current: 2,
    total: 2,
    statusColor: ReservationStatus.checkedIn.getStatusColor(),
    statusIconCard: ReservationStatus.checkedIn.getStatusIconCard(),
    date: DateTime(2026, 4, 21, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Main room',
    occasion: 'Romantic dinner',
    specialRequest: 'Déjà installés table T-02',
    participants: ['Sofien', 'Dorra'],
    tableNumber: 'T-02',
    numberOfGuests: 2,
  ),

// 8 - 27 Avril 2026 - checkedIn - Without alcohol - Open space - Birthday
  Booking(
    name: 'Khaled Ben Yedder',
    time: '09:00 PM',
    phone: 75395126,
    status: ReservationStatus.checkedIn.getStatusText(),
    current: 5,
    total: 5,
    statusColor: ReservationStatus.checkedIn.getStatusColor(),
    statusIconCard: ReservationStatus.checkedIn.getStatusIconCard(),
    date: DateTime(2026, 4, 21, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Apéro commencé',
    participants: ['Khaled', 'Aymen', 'Nourhene', 'Chedly', 'Olfa'],
    tableNumber: 'T-14',
    numberOfGuests: 5,
  ),

// 9 - 28 Avril 2026 - waitList - Without alcohol - Main room - Family dinner
  Booking(
    name: 'Mounir Ksouri',
    time: '07:00 PM',
    phone: 12398745,
    status: ReservationStatus.waitList.getStatusText(),
    current: 0,
    total: 4,
    statusColor: ReservationStatus.waitList.getStatusColor(),
    statusIconCard: ReservationStatus.waitList.getStatusIconCard(),
    date: DateTime(2026, 4, 22, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Main room',
    occasion: 'Family dinner',
    specialRequest: 'Rapeller si place disponible',
    participants: ['Mounir', 'Hela', 'Ayoub', 'Sirine'],
    tableNumber: 'T-20',
    numberOfGuests: 4,
  ),

// 10 - 29 Avril 2026 - full - Without alcohol - Main room - Family dinner
  Booking(
    name: 'Najoua Baccar',
    time: '08:00 PM',
    phone: 45678912,
    status: ReservationStatus.full.getStatusText(),
    current: 6,
    total: 6,
    statusColor: ReservationStatus.full.getStatusColor(),
    statusIconCard: ReservationStatus.full.getStatusIconCard(),
    date: DateTime(2026, 4, 22, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Main room',
    occasion: 'Family dinner',
    specialRequest: 'Complet - pas de nouvelles réservations',
    participants: ['Najoua', 'Rachid', 'Aicha', 'Mohamed', 'Fatma', 'Zied'],
    tableNumber: 'T-06',
    numberOfGuests: 6,
  ),

// MAI 2026

// 11 - 1 Mai 2026 - acceptedPaid - With alcohol - Open space - Family dinner
  Booking(
    name: 'Noureddine Bouazizi',
    time: '07:00 PM',
    phone: 55667788,
    status: ReservationStatus.acceptedPaid.getStatusText(),
    current: 5,
    total: 5,
    statusColor: ReservationStatus.acceptedPaid.getStatusColor(),
    statusIconCard: ReservationStatus.acceptedPaid.getStatusIconCard(),
    date: DateTime(2026, 4, 23, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Open space',
    occasion: 'Family dinner',
    specialRequest: 'Table près de la terrasse',
    participants: ['Noureddine', 'Samia', 'Omar', 'Yasmine', 'Karim'],
    tableNumber: 'T-16',
    numberOfGuests: 5,
  ),

// 12 - 3 Mai 2026 - pending - Without alcohol - Open space - Romantic dinner
  Booking(
    name: 'Karim Jaziri',
    time: '08:30 PM',
    phone: 44556677,
    status: ReservationStatus.pending.getStatusText(),
    current: 2,
    total: 2,
    statusColor: ReservationStatus.pending.getStatusColor(),
    statusIconCard: ReservationStatus.pending.getStatusIconCard(),
    date: DateTime(2026, 4, 23, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Open space',
    occasion: 'Romantic dinner',
    specialRequest: 'Vue sur le jardin',
    participants: ['Karim', 'Ines'],
    tableNumber: 'T-03',
    numberOfGuests: 2,
  ),

// 13 - 5 Mai 2026 - awaitingPayment - With alcohol - Open space - Birthday
  Booking(
    name: 'Amel Ghanmi',
    time: '10:00 PM',
    phone: 66554433,
    status: ReservationStatus.awaitingPayment.getStatusText(),
    current: 10,
    total: 10,
    statusColor: ReservationStatus.awaitingPayment.getStatusColor(),
    statusIconCard: ReservationStatus.awaitingPayment.getStatusIconCard(),
    date: DateTime(2026, 4, 23, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Bouteilles de champagne',
    participants: [
      'Amel',
      'Rania',
      'Wissem',
      'Imen',
      'Mourad',
      'Sofien',
      'Nadia',
      'Ali',
      'Mona',
      'Hichem'
    ],
    tableNumber: 'T-24',
    numberOfGuests: 10,
  ),

// 14 - 8 Mai 2026 - waitList - With alcohol - Open space - Romantic dinner
  Booking(
    name: 'Rym Karray',
    time: '09:30 PM',
    phone: 78912345,
    status: ReservationStatus.waitList.getStatusText(),
    current: 0,
    total: 2,
    statusColor: ReservationStatus.waitList.getStatusColor(),
    statusIconCard: ReservationStatus.waitList.getStatusIconCard(),
    date: DateTime(2026, 4, 24, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Open space',
    occasion: 'Romantic dinner',
    specialRequest: 'En attente d\'annulation',
    participants: ['Rym', 'Slim'],
    tableNumber: 'T-22',
    numberOfGuests: 2,
  ),

// 15 - 10 Mai 2026 - checkedIn - Without alcohol - Main room - Family dinner
  Booking(
    name: 'Wided Saidi',
    time: '07:15 PM',
    phone: 35715982,
    status: ReservationStatus.checkedIn.getStatusText(),
    current: 4,
    total: 4,
    statusColor: ReservationStatus.checkedIn.getStatusColor(),
    statusIconCard: ReservationStatus.checkedIn.getStatusIconCard(),
    date: DateTime(2026, 4, 24, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Main room',
    occasion: 'Family dinner',
    specialRequest: 'Entrés déjà servis',
    participants: ['Wided', 'Montassar', 'Eya', 'Yahya'],
    tableNumber: 'T-08',
    numberOfGuests: 4,
  ),

// 16 - 12 Mai 2026 - full - With alcohol - Main room - Romantic dinner
  Booking(
    name: 'Amor Chatti',
    time: '09:00 PM',
    phone: 32165498,
    status: ReservationStatus.full.getStatusText(),
    current: 2,
    total: 2,
    statusColor: ReservationStatus.full.getStatusColor(),
    statusIconCard: ReservationStatus.full.getStatusIconCard(),
    date: DateTime(2026, 4, 24, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Main room',
    occasion: 'Romantic dinner',
    specialRequest: 'Salle complète ce soir',
    participants: ['Amor', 'Lamia'],
    tableNumber: 'T-10',
    numberOfGuests: 2,
  ),

// 17 - 14 Mai 2026 - waitList - Without alcohol - Open space - Birthday
  Booking(
    name: 'Taieb Miled',
    time: '08:30 PM',
    phone: 45612378,
    status: ReservationStatus.waitList.getStatusText(),
    current: 0,
    total: 6,
    statusColor: ReservationStatus.waitList.getStatusColor(),
    statusIconCard: ReservationStatus.waitList.getStatusIconCard(),
    date: DateTime(2026, 4, 24, 18, 30),
    consumerProfile: 'Without alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Liste d\'attente prioritaire',
    participants: ['Taieb', 'Nejla', 'Walid', 'Samar', 'Fares', 'Emna'],
    tableNumber: 'T-24',
    numberOfGuests: 6,
  ),

// 18 - 17 Mai 2026 - refused - With alcohol - Open space - Birthday
  Booking(
    name: 'Zouhair Grira',
    time: '08:00 PM',
    phone: 15926348,
    status: ReservationStatus.refused.getStatusText(),
    current: 0,
    total: 4,
    statusColor: ReservationStatus.refused.getStatusColor(),
    statusIconCard: ReservationStatus.refused.getStatusIconCard(),
    date: DateTime(2026, 4, 25, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Refusé - trop de bruit',
    participants: ['Zouhair', 'Anis', 'Marwa', 'Firas'],
    tableNumber: 'T-13',
    numberOfGuests: 4,
  ),

// 19 - 20 Mai 2026 - cancelled - With alcohol - Main room - Family dinner
  Booking(
    name: 'Raouf Ben Hassine',
    time: '07:00 PM',
    phone: 35795146,
    status: ReservationStatus.cancelled.getStatusText(),
    current: 0,
    total: 5,
    statusColor: ReservationStatus.cancelled.getStatusColor(),
    statusIconCard: ReservationStatus.cancelled.getStatusIconCard(),
    date: DateTime(2026, 4, 25, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Main room',
    occasion: 'Family dinner',
    specialRequest: 'Annulé par client',
    participants: ['Raouf', 'Sabrine', 'Malek', 'Jasmine', 'Iskander'],
    tableNumber: 'T-19',
    numberOfGuests: 5,
  ),

// 20 - 25 Mai 2026 - noShow - With alcohol - Open space - Birthday
  Booking(
    name: 'Ali Gharbi',
    time: '09:00 PM',
    phone: 96385274,
    status: ReservationStatus.noShow.getStatusText(),
    current: 0,
    total: 6,
    statusColor: ReservationStatus.noShow.getStatusColor(),
    statusIconCard: ReservationStatus.noShow.getStatusIconCard(),
    date: DateTime(2026, 4, 25, 18, 30),
    consumerProfile: 'With alcohol',
    area: 'Open space',
    occasion: 'Birthday',
    specialRequest: 'Ne s\'est jamais présenté',
    participants: ['Ali', 'Syrine', 'Hamza', 'Chaima', 'Youssef', 'Nour'],
    tableNumber: 'T-23',
    numberOfGuests: 6,
  ),
];

List<Booking> getBookings() {
  return List<Booking>.from(bookingsList);
}

class ReservationStats {
  final int totalReservations;
  final int totalGuests;
  final Map<ReservationStatus, int> countsByStatus;
  final Map<ReservationStatus, int> guestsByStatus;

  ReservationStats({
    required this.totalReservations,
    required this.totalGuests,
    required this.countsByStatus,
    required this.guestsByStatus,
  });
}

ReservationStats computeReservationStats() {
  final counts = <ReservationStatus, int>{};
  final guests = <ReservationStatus, int>{};

  for (final s in ReservationStatus.values) {
    counts[s] = 0;
    guests[s] = 0;
  }

  for (final b in bookingsList) {
    for (final s in ReservationStatus.values) {
      if (s.getStatusText() == b.status) {
        counts[s] = counts[s]! + 1;
        guests[s] = guests[s]! + b.numberOfGuests;
        break;
      }
    }
  }

  final totalReservations = bookingsList.length;
  final totalGuests =
      bookingsList.fold<int>(0, (sum, b) => sum + b.numberOfGuests);

  return ReservationStats(
    totalReservations: totalReservations,
    totalGuests: totalGuests,
    countsByStatus: counts,
    guestsByStatus: guests,
  );
}

int getTotalReservations() => computeReservationStats().totalReservations;

int getTotalGuests() => computeReservationStats().totalGuests;

Map<ReservationStatus, int> getReservationCountByStatus() =>
    computeReservationStats().countsByStatus;

Map<ReservationStatus, int> getGuestsCountByStatus() =>
    computeReservationStats().guestsByStatus;
