import 'package:flutter/material.dart';

void main() {
  runApp(const ShobeClawsApp());
}

const Color kSageOlive = Color(0xFF7B876D);
const Color kCreamBg = Color(0xFFFDFBF7);
const Color kSoftYellow = Color(0xFFF5ECCD);
const Color kDustyPink = Color(0xFFD8A7A7);
const Color kCharcoal = Color(0xFF2D2A26);

const String kHeroAsset = 'assets/images/splash_nails.jpg';
const String kServiceBiabAsset = 'assets/images/biab.jpg';
const String kServiceGelAsset = 'assets/images/gel_manicure.jpg';
const String kServiceExtensionsAsset = 'assets/images/gel_extension.jpg';
const String kServiceNailArtAsset = 'assets/images/nail_art.jpg';
const String kServiceRemovalAsset = 'assets/images/biab.jpg';

TextStyle kDisplaySerif({
  double size = 24,
  FontWeight weight = FontWeight.w700,
  Color color = kCharcoal,
  double height = 1.2,
}) {
  return TextStyle(
    fontFamily: 'Georgia',
    fontFamilyFallback: const ['Times New Roman', 'serif'],
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );
}

class SalonImage extends StatelessWidget {
  final String assetPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Widget? overlay;

  const SalonImage({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
    this.overlay,
  });

  @override
  Widget build(BuildContext context) {
    Widget img = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                kDustyPink.withValues(alpha: 0.45),
                kSoftYellow,
                kSageOlive.withValues(alpha: 0.35),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.spa_outlined,
                  color: kSageOlive.withValues(alpha: 0.85),
                  size: 30,
                ),
                const SizedBox(height: 4),
                Text(
                  'Shobe.claws',
                  style: kDisplaySerif(size: 13, color: kSageOlive),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (overlay != null) {
      img = Stack(
        fit: StackFit.passthrough,
        children: [
          img,
          Positioned.fill(child: overlay!),
        ],
      );
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: img);
    }
    return img;
  }
}

enum UserRole { client, nailTech }

enum AppointmentStatus { pendingApproval, confirmed, completed, cancelled }

class UserAccount {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final UserRole role;

  const UserAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
  });
}

class NailService {
  final String id;
  final String name;
  final String category;
  final int basePrice;
  final String duration;
  final String longevity;
  final String description;
  final String aftercareTip;
  final String imageAsset;
  final List<String> includedSteps;

  const NailService({
    required this.id,
    required this.name,
    required this.category,
    required this.basePrice,
    required this.duration,
    required this.longevity,
    required this.description,
    required this.aftercareTip,
    required this.imageAsset,
    required this.includedSteps,
  });
}

class AddOnOption {
  final String id;
  final String name;
  final int price;

  const AddOnOption({
    required this.id,
    required this.name,
    required this.price,
  });
}

class LengthTier {
  final String label;
  final int extra;

  const LengthTier({required this.label, required this.extra});
}

class Appointment {
  final String id;
  final String clientName;
  final String clientPhone;
  final String clientEmail;
  final NailService service;
  final String nailShape;
  final String nailLength;
  final List<AddOnOption> addOns;
  final int totalPrice;
  final int downpaymentAmount;
  final DateTime date;
  final String timeSlot;
  final String notes;
  final AppointmentStatus status;
  final bool downpaymentAcknowledged;
  final String? techResponseNote;

  const Appointment({
    required this.id,
    required this.clientName,
    required this.clientPhone,
    required this.clientEmail,
    required this.service,
    required this.nailShape,
    required this.nailLength,
    required this.addOns,
    required this.totalPrice,
    this.downpaymentAmount = 200,
    required this.date,
    required this.timeSlot,
    required this.notes,
    required this.status,
    this.downpaymentAcknowledged = true,
    this.techResponseNote,
  });

  Appointment copyWith({
    AppointmentStatus? status,
    String? techResponseNote,
  }) {
    return Appointment(
      id: id,
      clientName: clientName,
      clientPhone: clientPhone,
      clientEmail: clientEmail,
      service: service,
      nailShape: nailShape,
      nailLength: nailLength,
      addOns: addOns,
      totalPrice: totalPrice,
      downpaymentAmount: downpaymentAmount,
      date: date,
      timeSlot: timeSlot,
      notes: notes,
      status: status ?? this.status,
      downpaymentAcknowledged: downpaymentAcknowledged,
      techResponseNote: techResponseNote ?? this.techResponseNote,
    );
  }
}

class StudioExpense {
  final String id;
  final String title;
  final int amount;
  final String monthKey;
  final DateTime date;

  const StudioExpense({
    required this.id,
    required this.title,
    required this.amount,
    required this.monthKey,
    required this.date,
  });
}

class MonthlySummaryRecord {
  final String monthKey;
  final int extraClients;
  final int weeklyProfit;

  const MonthlySummaryRecord({
    required this.monthKey,
    this.extraClients = 0,
    this.weeklyProfit = 0,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isReminder;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isReminder = false,
    this.isRead = false,
  });
}

class StudioDataStore extends ChangeNotifier {
  static const int requiredDownpayment = 200;
  static const String studioInviteCode = 'SHOBE2026';

  UserAccount? _currentUser;
  String _clientName = 'Angela Atibagos';
  String _clientPhone = '0917 842 3910';
  String _clientEmail = 'angela@shobeclaws.ph';
  String _preferredShape = 'Almond';
  String _allergyNotes = 'None / Sensitive cuticles';
  int _loyaltyStamps = 5;

  final List<UserAccount> _registeredAccounts = [
    const UserAccount(
      id: 'acc_client_1',
      name: 'Angela Atibagos',
      email: 'angela@shobeclaws.ph',
      phone: '0917 842 3910',
      password: 'password123',
      role: UserRole.client,
    ),
    const UserAccount(
      id: 'acc_tech_1',
      name: 'Shobe Studio Admin',
      email: 'tech@shobeclaws.ph',
      phone: '0917 555 0199',
      password: 'admin123',
      role: UserRole.nailTech,
    ),
  ];

  final List<NailService> services = const [
    NailService(
      id: 'biab',
      name: 'Structured BIAB Overlay',
      category: 'BIAB',
      basePrice: 950,
      duration: '90 mins',
      longevity: 'Lasts 3–4 Weeks',
      description:
          'Builder-in-a-Bottle reinforcing overlay that strengthens natural nails with a smooth, self-leveling apex and glossy finish.',
      aftercareTip:
          'Apply cuticle oil twice daily and avoid using nails as tools to maintain 3–4 weeks of lift-free retention.',
      imageAsset: kServiceBiabAsset,
      includedSteps: [
        'Russian e-file cuticle prep & shaping',
        'Dehydrator & acid-free primer bond',
        'Structured BIAB apex overlay',
        'Nourishing jojoba cuticle oil massage',
      ],
    ),
    NailService(
      id: 'soft_gel',
      name: 'Soft Gel Manicure',
      category: 'Gel',
      basePrice: 700,
      duration: '60 mins',
      longevity: 'Lasts 2–3 Weeks',
      description:
          'Lightweight, flexible Japanese/Korean soft gel color application with mirror-like shine and zero dry time.',
      aftercareTip:
          'Wear gloves when washing dishes with hot water to keep the high-gloss top coat crystal clear.',
      imageAsset: kServiceGelAsset,
      includedSteps: [
        'Gentle nail shaping & buffing',
        'Detailed cuticle clean-up',
        '2 coats of pigmented Korean gel polish',
        'Diamond non-wipe glossy top coat',
      ],
    ),
    NailService(
      id: 'gel_x',
      name: 'Soft Gel Extensions (Gel-X)',
      category: 'Extensions',
      basePrice: 1350,
      duration: '120 mins',
      longevity: 'Lasts 3–4 Weeks',
      description:
          'Full-cover soft gel tips sculpted to your chosen silhouette for instant, lightweight length without harsh acrylic odor.',
      aftercareTip:
          'Book an infill or soak-off removal at week 3–4; never peel or force off extensions.',
      imageAsset: kServiceExtensionsAsset,
      includedSteps: [
        'Custom tip sizing & cuticle prep',
        'Extend gel full-well curing',
        'Precision filing & shape refinement',
        'Single-tone gel color + cuticle care',
      ],
    ),
    NailService(
      id: 'bespoke_art',
      name: 'Bespoke Minimalist Nail Art Set',
      category: 'Nail Art',
      basePrice: 1200,
      duration: '110 mins',
      longevity: 'Lasts 3–4 Weeks',
      description:
          'Custom hand-painted micro-French, aura airbrush, chrome glaze, or 3D gel accents tailored to your mood board.',
      aftercareTip:
          'Avoid harsh acetone-based lotions and moisturize hands regularly to preserve chrome and 3D details.',
      imageAsset: kServiceNailArtAsset,
      includedSteps: [
        'BIAB or soft gel base prep',
        'Custom shade & design consultation',
        'Hand-painted art / chrome / charm placement',
        'Double-sealed scratch-resistant top coat',
      ],
    ),
    NailService(
      id: 'removal_care',
      name: 'Gentle Soak-Off & Nail Rehab',
      category: 'Care & Removal',
      basePrice: 450,
      duration: '45 mins',
      longevity: 'Healthy Reset',
      description:
          'Damage-free e-file debulking and warm steam/foil soak-off followed by keratin nail bed strengthening treatment.',
      aftercareTip:
          'Keep nails hydrated with keratin serum for 48 hours after removal for optimal nail plate recovery.',
      imageAsset: kServiceRemovalAsset,
      includedSteps: [
        'Safe top-layer debulking',
        'Gentle acetone wrap soak-off',
        'Cuticle tidy & length balancing',
        'IBX / keratin strengthening serum',
      ],
    ),
  ];

  final List<AddOnOption> availableAddOns = const [
    AddOnOption(id: 'french', name: 'Micro French Tips', price: 150),
    AddOnOption(id: 'chrome', name: 'Pearl / Glazed Chrome', price: 180),
    AddOnOption(id: 'aura', name: 'Airbrush Aura Blend', price: 200),
    AddOnOption(id: 'charms', name: '3D Gel / Coquette Charms', price: 220),
    AddOnOption(id: 'soakoff', name: 'Old Set Soak-Off Removal', price: 250),
  ];

  late final Map<DateTime, List<String>> _techOpenSlots;
  late final List<Appointment> _appointments;
  late final List<StudioExpense> _expenses;
  late final List<MonthlySummaryRecord> _monthlySummaries;
  late final List<AppNotification> _notifications;

  StudioDataStore() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final day3 = today.add(const Duration(days: 3));
    final day5 = today.add(const Duration(days: 5));
    final day7 = today.add(const Duration(days: 7));

    _techOpenSlots = {
      today: ['10:00 AM', '01:30 PM', '04:00 PM'],
      tomorrow: ['10:00 AM', '12:30 PM', '03:00 PM', '05:30 PM'],
      day3: ['11:00 AM', '02:00 PM', '04:30 PM'],
      day5: ['10:00 AM', '01:00 PM', '03:30 PM'],
      day7: ['10:30 AM', '02:30 PM'],
    };

    final currentMonthKey = formatMonthKey(today);
    final prevMonthDate = DateTime(today.year, today.month - 1, 1);
    final prevMonthKey = formatMonthKey(prevMonthDate);

    _appointments = [
      Appointment(
        id: 'APT-1041',
        clientName: 'Angela Atibagos',
        clientPhone: '0917 842 3910',
        clientEmail: 'angela@shobeclaws.ph',
        service: services[0],
        nailShape: 'Almond',
        nailLength: 'Medium (+₱100)',
        addOns: [availableAddOns[1]],
        totalPrice: 1230,
        date: today,
        timeSlot: '01:30 PM',
        notes: 'Milky nude base with subtle pearl chrome please.',
        status: AppointmentStatus.confirmed,
        techResponseNote: 'Confirmed! ₱200 downpayment verified.',
      ),
      Appointment(
        id: 'APT-1042',
        clientName: 'Clarisse Mendoza',
        clientPhone: '0918 302 1145',
        clientEmail: 'clarisse.m@email.com',
        service: services[2],
        nailShape: 'Coffin',
        nailLength: 'Long (+₱200)',
        addOns: [availableAddOns[0], availableAddOns[3]],
        totalPrice: 1920,
        date: tomorrow,
        timeSlot: '03:00 PM',
        notes: 'Sage green micro french with tiny ribbon charms.',
        status: AppointmentStatus.pendingApproval,
      ),
      Appointment(
        id: 'APT-1038',
        clientName: 'Bianca Reyes',
        clientPhone: '0927 611 9082',
        clientEmail: 'bianca.r@email.com',
        service: services[3],
        nailShape: 'Squoval',
        nailLength: 'Short (Base)',
        addOns: [availableAddOns[2]],
        totalPrice: 1400,
        date: today.subtract(const Duration(days: 4)),
        timeSlot: '11:00 AM',
        notes: 'Peach aura nails.',
        status: AppointmentStatus.completed,
        techResponseNote: 'Completed session.',
      ),
      Appointment(
        id: 'APT-1029',
        clientName: 'Katrina Lim',
        clientPhone: '0917 990 4412',
        clientEmail: 'katrina@email.com',
        service: services[2],
        nailShape: 'Almond',
        nailLength: 'Medium (+₱100)',
        addOns: [availableAddOns[0]],
        totalPrice: 1600,
        date: prevMonthDate.add(const Duration(days: 10)),
        timeSlot: '02:00 PM',
        notes: 'Classic bridal french extensions.',
        status: AppointmentStatus.completed,
      ),
    ];

    _expenses = [
      StudioExpense(
        id: 'EXP-1',
        title: 'Korean Gel Polish & BIAB Restock',
        amount: 1450,
        monthKey: currentMonthKey,
        date: today.subtract(const Duration(days: 2)),
      ),
      StudioExpense(
        id: 'EXP-2',
        title: 'Disposable Files, Lint-Free Wipes & Acetone',
        amount: 620,
        monthKey: currentMonthKey,
        date: today.subtract(const Duration(days: 1)),
      ),
      StudioExpense(
        id: 'EXP-3',
        title: 'Studio Electricity & Sanitizer Refill',
        amount: 950,
        monthKey: prevMonthKey,
        date: prevMonthDate.add(const Duration(days: 15)),
      ),
    ];

    _monthlySummaries = [
      MonthlySummaryRecord(
        monthKey: currentMonthKey,
        extraClients: 14,
        weeklyProfit: 3450,
      ),
      MonthlySummaryRecord(
        monthKey: prevMonthKey,
        extraClients: 22,
        weeklyProfit: 4100,
      ),
    ];

    _notifications = [
      AppNotification(
        id: 'N-1',
        title: 'Same-Day Appointment Reminder',
        body:
            'Hi Angela! Reminder for your Structured BIAB Overlay today at 01:30 PM. Please arrive 5 mins early.',
        timestamp: today.add(const Duration(hours: 8)),
        isReminder: true,
      ),
      AppNotification(
        id: 'N-2',
        title: 'Booking Confirmed by Nail Tech',
        body:
            'Your booking APT-1041 has been confirmed. ₱200 downpayment is locked in.',
        timestamp: today.subtract(const Duration(hours: 14)),
      ),
    ];
  }

  UserAccount? get currentUser => _currentUser;
  UserRole get activeRole => _currentUser?.role ?? UserRole.client;
  String get clientName => _clientName;
  String get clientPhone => _clientPhone;
  String get clientEmail => _clientEmail;
  String get preferredShape => _preferredShape;
  String get allergyNotes => _allergyNotes;
  int get loyaltyStamps => _loyaltyStamps;

  List<Appointment> get appointments => List.unmodifiable(_appointments);
  List<StudioExpense> get expenses => List.unmodifiable(_expenses);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadNotificationCount =>
      _notifications.where((n) => !n.isRead).length;

  String? signIn({
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    for (final acc in _registeredAccounts) {
      if (acc.email.toLowerCase() == normalizedEmail) {
        if (acc.password != password) {
          return 'Incorrect password. Please try again.';
        }
        _currentUser = acc;
        if (acc.role == UserRole.client) {
          _clientName = acc.name;
          _clientEmail = acc.email;
          _clientPhone = acc.phone;
        }
        notifyListeners();
        return null;
      }
    }
    return 'Account not found. Please check your email or sign up.';
  }

  String? registerAccount({
    required String name,
    required String phone,
    required String email,
    required String password,
    required UserRole role,
    String? studioInviteCode,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    if (_registeredAccounts
        .any((a) => a.email.toLowerCase() == normalizedEmail)) {
      return 'An account with this email already exists.';
    }
    if (role == UserRole.nailTech &&
        (studioInviteCode ?? '').trim().toUpperCase() != studioInviteCode) {
      return 'Invalid Studio Invite Code. Contact studio owner (Hint: SHOBE2026).';
    }

    final newAcc = UserAccount(
      id: 'acc_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      email: normalizedEmail,
      phone: phone.trim(),
      password: password,
      role: role,
    );
    _registeredAccounts.add(newAcc);
    _currentUser = newAcc;

    if (role == UserRole.client) {
      _clientName = newAcc.name;
      _clientEmail = newAcc.email;
      _clientPhone = newAcc.phone;
      _loyaltyStamps = 1;
    }

    notifyListeners();
    return null;
  }

  void signOut() {
    _currentUser = null;
    notifyListeners();
  }

  List<Appointment> get clientAppointments {
    return _appointments
        .where((a) => a.clientEmail.toLowerCase() == _clientEmail.toLowerCase())
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  List<Appointment> get upcomingClientReminders {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return clientAppointments.where((a) {
      final d = DateTime(a.date.year, a.date.month, a.date.day);
      final diff = d.difference(today).inDays;
      return (a.status == AppointmentStatus.confirmed ||
              a.status == AppointmentStatus.pendingApproval) &&
          diff >= 0 &&
          diff <= 2;
    }).toList();
  }

  DateTime _normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

  bool isDateAvailable(DateTime day) {
    final key = _normalizeDate(day);
    final slots = _techOpenSlots[key];
    return slots != null && slots.isNotEmpty;
  }

  List<String> getAvailableSlotsForDate(DateTime day) {
    final key = _normalizeDate(day);
    final openSlots = List<String>.from(_techOpenSlots[key] ?? []);
    final bookedSlots = _appointments
        .where(
          (a) =>
              _normalizeDate(a.date) == key &&
              a.status != AppointmentStatus.cancelled,
        )
        .map((a) => a.timeSlot)
        .toSet();
    return openSlots.where((s) => !bookedSlots.contains(s)).toList();
  }

  List<String> getAllConfiguredSlotsForDate(DateTime day) {
    return List<String>.from(_techOpenSlots[_normalizeDate(day)] ?? []);
  }

  void toggleTechSlot(DateTime day, String slot) {
    final key = _normalizeDate(day);
    final existing = List<String>.from(_techOpenSlots[key] ?? []);
    if (existing.contains(slot)) {
      existing.remove(slot);
    } else {
      existing.add(slot);
    }
    if (existing.isEmpty) {
      _techOpenSlots.remove(key);
    } else {
      _techOpenSlots[key] = existing;
    }
    notifyListeners();
  }

  void openFullDayForTech(DateTime day) {
    final key = _normalizeDate(day);
    _techOpenSlots[key] = ['10:00 AM', '12:30 PM', '03:00 PM', '05:30 PM'];
    notifyListeners();
  }

  void closeFullDayForTech(DateTime day) {
    _techOpenSlots.remove(_normalizeDate(day));
    notifyListeners();
  }

  Appointment createBooking({
    required NailService service,
    required String nailShape,
    required String nailLength,
    required List<AddOnOption> addOns,
    required int totalPrice,
    required DateTime date,
    required String timeSlot,
    required String notes,
  }) {
    final newApt = Appointment(
      id: 'APT-${1043 + _appointments.length}',
      clientName: _clientName,
      clientPhone: _clientPhone,
      clientEmail: _clientEmail,
      service: service,
      nailShape: nailShape,
      nailLength: nailLength,
      addOns: addOns,
      totalPrice: totalPrice,
      downpaymentAmount: requiredDownpayment,
      date: _normalizeDate(date),
      timeSlot: timeSlot,
      notes: notes.trim(),
      status: AppointmentStatus.pendingApproval,
      downpaymentAcknowledged: true,
    );

    _appointments.insert(0, newApt);
    _notifications.insert(
      0,
      AppNotification(
        id: 'N-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Booking Request Submitted',
        body:
            '${service.name} on ${formatShortDate(date)} ($timeSlot) is awaiting Nail Tech confirmation. ₱200 downpayment noted.',
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
    return newApt;
  }

  AppointmentStatus? cancelAppointment(String id) {
    final idx = _appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return null;
    final previous = _appointments[idx].status;
    _appointments[idx] = _appointments[idx].copyWith(
      status: AppointmentStatus.cancelled,
      techResponseNote:
          'Cancelled by client (₱200 downpayment non-refundable policy applied).',
    );
    _notifications.insert(
      0,
      AppNotification(
        id: 'N-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Appointment Cancelled',
        body:
            'Booking ${_appointments[idx].id} was cancelled. Per studio policy, the ₱200 downpayment is forfeited.',
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
    return previous;
  }

  void restoreAppointment(String id, AppointmentStatus previousStatus) {
    final idx = _appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    _appointments[idx] = _appointments[idx].copyWith(
      status: previousStatus,
      techResponseNote: 'Restored by client.',
    );
    notifyListeners();
  }

  void updateAppointmentStatus(
    String id,
    AppointmentStatus newStatus, {
    String? techNote,
  }) {
    final idx = _appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final old = _appointments[idx];
    _appointments[idx] = old.copyWith(
      status: newStatus,
      techResponseNote: techNote,
    );

    if (newStatus == AppointmentStatus.confirmed) {
      _notifications.insert(
        0,
        AppNotification(
          id: 'N-${DateTime.now().millisecondsSinceEpoch}',
          title: 'Nail Tech Confirmed Your Slot!',
          body:
              '${old.service.name} on ${formatShortDate(old.date)} at ${old.timeSlot} is confirmed.',
          timestamp: DateTime.now(),
        ),
      );
    } else if (newStatus == AppointmentStatus.completed &&
        old.status != AppointmentStatus.completed) {
      if (_loyaltyStamps < 8) {
        _loyaltyStamps += 1;
      }
    }
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void updateClientProfile({
    required String name,
    required String phone,
    required String preferredShape,
    required String allergyNotes,
  }) {
    _clientName = name.trim();
    _clientPhone = phone.trim();
    _preferredShape = preferredShape;
    _allergyNotes = allergyNotes.trim();
    notifyListeners();
  }

  List<String> get trackedMonths {
    final keys = <String>{
      for (final s in _monthlySummaries) s.monthKey,
      formatMonthKey(DateTime.now()),
      for (final a in _appointments) formatMonthKey(a.date),
      for (final e in _expenses) e.monthKey,
    };
    return keys.toList();
  }

  MonthlySummaryRecord getSummaryForMonth(String monthKey) {
    return _monthlySummaries.firstWhere(
      (s) => s.monthKey == monthKey,
      orElse: () => MonthlySummaryRecord(monthKey: monthKey),
    );
  }

  void addCustomMonth(String monthLabel, {int initialWeeklyProfit = 0}) {
    final clean = monthLabel.trim();
    if (clean.isEmpty) return;
    final exists = _monthlySummaries
        .any((s) => s.monthKey.toLowerCase() == clean.toLowerCase());
    if (!exists) {
      _monthlySummaries.insert(
        0,
        MonthlySummaryRecord(
          monthKey: clean,
          extraClients: 0,
          weeklyProfit: initialWeeklyProfit,
        ),
      );
      notifyListeners();
    }
  }

  void updateMonthlySummary(
    String monthKey, {
    required int extraClients,
    required int weeklyProfit,
  }) {
    final idx = _monthlySummaries.indexWhere((s) => s.monthKey == monthKey);
    final updated = MonthlySummaryRecord(
      monthKey: monthKey,
      extraClients: extraClients < 0 ? 0 : extraClients,
      weeklyProfit: weeklyProfit < 0 ? 0 : weeklyProfit,
    );
    if (idx == -1) {
      _monthlySummaries.insert(0, updated);
    } else {
      _monthlySummaries[idx] = updated;
    }
    notifyListeners();
  }

  void addExpense({
    required String title,
    required int amount,
    required String monthKey,
  }) {
    if (title.trim().isEmpty || amount <= 0) return;
    _expenses.insert(
      0,
      StudioExpense(
        id: 'EXP-${DateTime.now().millisecondsSinceEpoch}',
        title: title.trim(),
        amount: amount,
        monthKey: monthKey,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  List<Appointment> appointmentsForMonth(String monthKey) {
    return _appointments
        .where(
          (a) =>
              formatMonthKey(a.date) == monthKey &&
              a.status != AppointmentStatus.cancelled,
        )
        .toList();
  }

  int clientCountForMonth(String monthKey) {
    final bookedCount = appointmentsForMonth(monthKey).length;
    final manualExtra = getSummaryForMonth(monthKey).extraClients;
    return bookedCount + manualExtra;
  }

  int weeklyProfitForMonth(String monthKey) {
    return getSummaryForMonth(monthKey).weeklyProfit;
  }

  List<StudioExpense> expensesForMonth(String monthKey) {
    return _expenses.where((e) => e.monthKey == monthKey).toList();
  }

  int grossRevenueForMonth(String monthKey) {
    final bookedRev = appointmentsForMonth(monthKey)
        .fold<int>(0, (sum, item) => sum + item.totalPrice);
    final cancelledFees = _appointments
        .where(
          (a) =>
              formatMonthKey(a.date) == monthKey &&
              a.status == AppointmentStatus.cancelled,
        )
        .fold<int>(0, (sum, item) => sum + item.downpaymentAmount);
    return bookedRev + cancelledFees;
  }

  int totalExpensesForMonth(String monthKey) {
    return expensesForMonth(monthKey)
        .fold<int>(0, (sum, item) => sum + item.amount);
  }

  int netProfitForMonth(String monthKey) {
    return grossRevenueForMonth(monthKey) - totalExpensesForMonth(monthKey);
  }
}

class StudioScope extends InheritedNotifier<StudioDataStore> {
  const StudioScope({
    super.key,
    required StudioDataStore store,
    required super.child,
  }) : super(notifier: store);

  static StudioDataStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StudioScope>();
    assert(scope != null, 'No StudioScope found in widget tree');
    return scope!.notifier!;
  }
}

String formatPeso(int amount) {
  final str = amount.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    final reverseIdx = str.length - i;
    if (i > 0 && reverseIdx % 3 == 0) buffer.write(',');
    buffer.write(str[i]);
  }
  return '₱$buffer';
}

const List<String> _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatShortDate(DateTime date) {
  return '${_monthNames[date.month - 1]} ${date.day}, ${date.year}';
}

String formatMonthKey(DateTime date) {
  return '${_monthNames[date.month - 1]} ${date.year}';
}

class ShobeClawsApp extends StatefulWidget {
  const ShobeClawsApp({super.key});

  @override
  State<ShobeClawsApp> createState() => _ShobeClawsAppState();
}

class _ShobeClawsAppState extends State<ShobeClawsApp> {
  final StudioDataStore _store = StudioDataStore();

  @override
  Widget build(BuildContext context) {
    return StudioScope(
      store: _store,
      child: MaterialApp(
        title: 'Shobe.claws',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: kCreamBg,
          colorScheme: ColorScheme.fromSeed(
            seedColor: kSageOlive,
            primary: kSageOlive,
            secondary: kDustyPink,
            surface: kCreamBg,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: kCreamBg,
            foregroundColor: kCharcoal,
            elevation: 0,
            centerTitle: false,
            titleTextStyle: kDisplaySerif(size: 22),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kSageOlive,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kSageOlive.withValues(alpha: 0.25)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kSageOlive.withValues(alpha: 0.25)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: kSageOlive, width: 1.6),
            ),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

class WaveHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.84)
      ..cubicTo(
        size.width * 0.72,
        size.height * 1.03,
        size.width * 0.34,
        size.height * 0.68,
        0,
        size.height * 0.85,
      )
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class TopographicWavePainter extends CustomPainter {
  final Color baseColor;
  final Color lineColor;

  const TopographicWavePainter({
    required this.baseColor,
    required this.lineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()..color = baseColor;
    final wavePath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.84)
      ..cubicTo(
        size.width * 0.72,
        size.height * 1.03,
        size.width * 0.34,
        size.height * 0.68,
        0,
        size.height * 0.85,
      )
      ..close();

    canvas.drawPath(wavePath, fillPaint);

    canvas.save();
    canvas.clipPath(wavePath);

    final contourPaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;

    for (int i = 1; i <= 7; i++) {
      final radiusX = size.width * (0.14 * i);
      final radiusY = size.height * (0.11 * i);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.62, size.height * 0.25),
          width: radiusX * 1.9,
          height: radiusY * 1.45,
        ),
        contourPaint,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.22, size.height * 0.68),
          width: radiusX * 1.6,
          height: radiusY * 1.25,
        ),
        contourPaint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: height * 0.56,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipPath(
                    clipper: WaveHeaderClipper(),
                    child: SalonImage(
                      assetPath: kHeroAsset,
                      fit: BoxFit.cover,
                      overlay: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.35),
                              kDustyPink.withValues(alpha: 0.55),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.spa_outlined,
                          size: 38,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Shobe.claws',
                        style: kDisplaySerif(
                          size: 34,
                          color: Colors.white,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 16, 32, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome',
                    style: kDisplaySerif(
                      size: 34,
                      color: kCharcoal,
                      weight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Book bespoke BIAB, soft gel, and nail extension sessions or manage your studio schedule effortlessly.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.55,
                      color: kCharcoal.withValues(alpha: 0.65),
                    ),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(28),
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const AuthScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Continue',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: kCharcoal.withValues(alpha: 0.75),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 44,
                              height: 44,
                              decoration: const BoxDecoration(
                                color: kDustyPink,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController(text: 'angela@shobeclaws.ph');
  final _passwordCtrl = TextEditingController(text: 'password123');
  final _inviteCodeCtrl = TextEditingController();

  bool _isSignUp = false;
  bool _rememberMe = true;
  bool _obscurePassword = true;
  UserRole _signUpRole = UserRole.client;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _inviteCodeCtrl.dispose();
    super.dispose();
  }

  void _switchMode(bool signUp) {
    setState(() {
      _isSignUp = signUp;
      _formKey.currentState?.reset();
      if (_isSignUp) {
        _nameCtrl.clear();
        _phoneCtrl.clear();
        _emailCtrl.clear();
        _passwordCtrl.clear();
        _inviteCodeCtrl.clear();
      } else {
        _emailCtrl.text = 'angela@shobeclaws.ph';
        _passwordCtrl.text = 'password123';
      }
    });
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final store = StudioScope.of(context);
    String? error;

    if (_isSignUp) {
      error = store.registerAccount(
        name: _nameCtrl.text,
        phone: _phoneCtrl.text,
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
        role: _signUpRole,
        studioInviteCode: _inviteCodeCtrl.text,
      );
    } else {
      error = store.signIn(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
    }

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: const Color(0xFFB3261E),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final isTech = store.activeRole == UserRole.nailTech;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => isTech ? const NailTechShell() : const ClientShell(),
      ),
    );
  }

  InputDecoration _underlineFieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: kCharcoal.withValues(alpha: 0.42),
        fontSize: 14,
      ),
      prefixIcon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 19, color: kCharcoal.withValues(alpha: 0.55)),
          const SizedBox(width: 10),
          Container(
            width: 1,
            height: 18,
            color: kCharcoal.withValues(alpha: 0.2),
          ),
          const SizedBox(width: 10),
        ],
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 36),
      suffixIcon: suffix,
      filled: false,
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
      enabledBorder: UnderlineInputBorder(
        borderSide:
            BorderSide(color: kDustyPink.withValues(alpha: 0.65), width: 1.3),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: kDustyPink, width: 2),
      ),
      errorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFB3261E), width: 1.3),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFB3261E), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topWaveHeight = _isSignUp ? 175.0 : 245.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: topWaveHeight,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipPath(
                      clipper: WaveHeaderClipper(),
                      child: SalonImage(
                        assetPath: kHeroAsset,
                        fit: BoxFit.cover,
                        overlay: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.42),
                                kDustyPink.withValues(alpha: 0.52),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          'Shobe.claws',
                          style: kDisplaySerif(
                            size: 26,
                            color: Colors.white,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 4, 28, 32),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isSignUp ? 'Sign up' : 'Sign in',
                      style: kDisplaySerif(
                        size: 32,
                        color: kCharcoal,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 68,
                      height: 3.5,
                      decoration: BoxDecoration(
                        color: kDustyPink,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (_isSignUp) ...[
                      Row(
                        children: [
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('Client Account'),
                              selected: _signUpRole == UserRole.client,
                              selectedColor: kDustyPink.withValues(alpha: 0.25),
                              onSelected: (_) =>
                                  setState(() => _signUpRole = UserRole.client),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('Nail Tech Account'),
                              selected: _signUpRole == UserRole.nailTech,
                              selectedColor: kSageOlive.withValues(alpha: 0.25),
                              onSelected: (_) => setState(
                                () => _signUpRole = UserRole.nailTech,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Full Name',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      TextFormField(
                        controller: _nameCtrl,
                        decoration: _underlineFieldDecoration(
                          hint: 'Enter your full name',
                          icon: Icons.person_outline_rounded,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Mobile Number',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      TextFormField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: _underlineFieldDecoration(
                          hint: '09XX XXX XXXX',
                          icon: Icons.phone_outlined,
                        ),
                        validator: (v) => (v == null || v.trim().length < 7)
                            ? 'Enter valid mobile number'
                            : null,
                      ),
                      const SizedBox(height: 16),
                    ],
                    const Text(
                      'Email',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _underlineFieldDecoration(
                        hint: 'demo@shobeclaws.ph',
                        icon: Icons.mail_outline_rounded,
                      ),
                      validator: (v) => (v == null || !v.contains('@'))
                          ? 'Enter valid email'
                          : null,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Password',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    TextFormField(
                      controller: _passwordCtrl,
                      obscureText: _obscurePassword,
                      decoration: _underlineFieldDecoration(
                        hint: 'Enter your password',
                        icon: Icons.lock_outline_rounded,
                        suffix: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 19,
                            color: kCharcoal.withValues(alpha: 0.5),
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                      validator: (v) => (v == null || v.length < 4)
                          ? 'Minimum 4 characters'
                          : null,
                    ),
                    if (_isSignUp && _signUpRole == UserRole.nailTech) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Studio Invite Code',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      TextFormField(
                        controller: _inviteCodeCtrl,
                        decoration: _underlineFieldDecoration(
                          hint: 'SHOBE2026',
                          icon: Icons.verified_user_outlined,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Invite code required'
                            : null,
                      ),
                    ],
                    if (!_isSignUp) ...[
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: Checkbox(
                              value: _rememberMe,
                              activeColor: kDustyPink,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              onChanged: (v) =>
                                  setState(() => _rememberMe = v ?? true),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Remember Me',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Client: angela@shobeclaws.ph / password123  |  Tech: tech@shobeclaws.ph / admin123',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: kDustyPink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kDustyPink,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          _isSignUp ? 'Create Account' : 'Sign in',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _isSignUp
                              ? 'Already have an Account? '
                              : "Don't have an Account? ",
                          style: TextStyle(
                            fontSize: 13,
                            color: kCharcoal.withValues(alpha: 0.65),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _switchMode(!_isSignUp),
                          child: Text(
                            _isSignUp ? 'Sign in' : 'Sign up',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: kDustyPink,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ClientShell extends StatefulWidget {
  final int initialIndex;
  const ClientShell({super.key, this.initialIndex = 0});

  @override
  State<ClientShell> createState() => _ClientShellState();
}

class _ClientShellState extends State<ClientShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ClientHomeScreen(
        onExploreServices: () => setState(() => _currentIndex = 1),
        onViewSchedule: () => setState(() => _currentIndex = 2),
      ),
      const ServicesCatalogScreen(),
      const ClientScheduleScreen(),
      const ClientProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: Colors.white,
        indicatorColor: kDustyPink.withValues(alpha: 0.35),
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: kSageOlive),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            selectedIcon: Icon(Icons.spa_rounded, color: kSageOlive),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today_rounded, color: kSageOlive),
            label: 'My Schedule',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: kSageOlive),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class ClientHomeScreen extends StatelessWidget {
  final VoidCallback onExploreServices;
  final VoidCallback onViewSchedule;

  const ClientHomeScreen({
    super.key,
    required this.onExploreServices,
    required this.onViewSchedule,
  });

  void _showNotificationsSheet(BuildContext context, StudioDataStore store) {
    store.markAllNotificationsRead();
    showModalBottomSheet(
      context: context,
      backgroundColor: kCreamBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notifications & Reminders', style: kDisplaySerif(size: 20)),
              const SizedBox(height: 12),
              if (store.notifications.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text('No notifications yet.'),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: store.notifications.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final n = store.notifications[i];
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: n.isReminder ? kSoftYellow : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: kSageOlive.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              n.isReminder
                                  ? Icons.alarm_rounded
                                  : Icons.notifications_active_outlined,
                              color: kSageOlive,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    n.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    n.body,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      height: 1.35,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final reminders = store.upcomingClientReminders;

    return Scaffold(
      appBar: AppBar(
        title: Text('Shobe.claws', style: kDisplaySerif(size: 24)),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                tooltip: 'Notifications & Reminders',
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () => _showNotificationsSheet(context, store),
              ),
              if (store.unreadNotificationCount > 0)
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      color: Color(0xFFB3261E),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${store.clientName.split(' ').first} ✨',
              style: TextStyle(
                color: kCharcoal.withValues(alpha: 0.72),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            if (reminders.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: kSoftYellow,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: kSageOlive.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: kSageOlive,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.event_available_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Upcoming Appointment Reminder',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${reminders.first.service.name} • ${formatShortDate(reminders.first.date)} at ${reminders.first.timeSlot}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: onViewSchedule,
                      child: const Text('View'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 195,
                width: double.infinity,
                child: SalonImage(
                  assetPath: kHeroAsset,
                  fit: BoxFit.cover,
                  overlay: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                        colors: [
                          Colors.black.withValues(alpha: 0.72),
                          Colors.black.withValues(alpha: 0.15),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: kDustyPink,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Bespoke Nail Studio',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: kCharcoal,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Sculpted Claws,\nHealthy Natural Nails.',
                          style: kDisplaySerif(
                            size: 22,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: onExploreServices,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kCreamBg,
                            foregroundColor: kCharcoal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          child: const Text('Book an Appointment'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Signature Services', style: kDisplaySerif(size: 19)),
                TextButton(
                  onPressed: onExploreServices,
                  child: const Text('See All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 215,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: store.services.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, idx) {
                  final svc = store.services[idx];
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ServiceDetailScreen(service: svc),
                        ),
                      );
                    },
                    child: Container(
                      width: 185,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: kSageOlive.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SalonImage(
                            assetPath: svc.imageAsset,
                            height: 115,
                            width: 185,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(18),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(11),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  svc.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${formatPeso(svc.basePrice)} • ${svc.duration}',
                                  style: const TextStyle(
                                    color: kSageOlive,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  svc.longevity,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: kCharcoal.withValues(alpha: 0.65),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            Text('Nail Aftercare & Longevity', style: kDisplaySerif(size: 19)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: kDustyPink.withValues(alpha: 0.5)),
              ),
              child: const Column(
                children: [
                  _AftercareBullet(
                    icon: Icons.water_drop_outlined,
                    title: 'Hydrate Cuticles Daily',
                    subtitle:
                        'Apply jojoba cuticle oil morning & night to prevent lifting and keep BIAB flexible.',
                  ),
                  Divider(height: 18),
                  _AftercareBullet(
                    icon: Icons.cleaning_services_outlined,
                    title: 'Protect Against Harsh Chemicals',
                    subtitle:
                        'Wear gloves during chores and avoid prolonged hot water soaking in the first 24 hours.',
                  ),
                  Divider(height: 18),
                  _AftercareBullet(
                    icon: Icons.event_repeat_rounded,
                    title: '3–4 Week Maintenance Cycle',
                    subtitle:
                        'Book a structured infill or gentle soak-off on time—never peel off gel extensions.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AftercareBullet extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _AftercareBullet({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 17,
          backgroundColor: kSoftYellow,
          child: Icon(icon, size: 18, color: kSageOlive),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: kCharcoal.withValues(alpha: 0.75),
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ServicesCatalogScreen extends StatefulWidget {
  const ServicesCatalogScreen({super.key});

  @override
  State<ServicesCatalogScreen> createState() => _ServicesCatalogScreenState();
}

class _ServicesCatalogScreenState extends State<ServicesCatalogScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final categories = [
      'All',
      'BIAB',
      'Gel',
      'Extensions',
      'Nail Art',
      'Care & Removal',
    ];

    final filtered = store.services.where((s) {
      final matchesCat =
          _selectedCategory == 'All' || s.category == _selectedCategory;
      final matchesQuery =
          s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              s.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCat && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Nail Services Menu')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: const InputDecoration(
                hintText: 'Search BIAB, Gel-X, French, Removal...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, idx) {
                final cat = categories[idx];
                final isSelected = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  selectedColor: kSageOlive,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : kCharcoal,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, idx) {
                final svc = filtered[idx];
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ServiceDetailScreen(service: svc),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: kSageOlive.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Row(
                      children: [
                        SalonImage(
                          assetPath: svc.imageAsset,
                          width: 112,
                          height: 126,
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(18),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: kSoftYellow,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        svc.longevity,
                                        style: const TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: kSageOlive,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      formatPeso(svc.basePrice),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 15,
                                        color: kSageOlive,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  svc.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  svc.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: kCharcoal.withValues(alpha: 0.72),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceDetailScreen extends StatefulWidget {
  final NailService service;
  const ServiceDetailScreen({super.key, required this.service});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  String _selectedShape = 'Almond';
  int _selectedLengthIdx = 0;
  final Set<String> _selectedAddOnIds = {};

  final List<LengthTier> _lengthTiers = const [
    LengthTier(label: 'Short (Base)', extra: 0),
    LengthTier(label: 'Medium (+₱100)', extra: 100),
    LengthTier(label: 'Long (+₱200)', extra: 200),
  ];

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final shapes = ['Almond', 'Coffin', 'Squoval', 'Stiletto', 'Round'];

    final lengthExtra = _lengthTiers[_selectedLengthIdx].extra;
    final selectedAddOns = store.availableAddOns
        .where((a) => _selectedAddOnIds.contains(a.id))
        .toList();
    final addOnsTotal =
        selectedAddOns.fold<int>(0, (sum, item) => sum + item.price);
    final totalPrice = widget.service.basePrice + lengthExtra + addOnsTotal;

    return Scaffold(
      appBar: AppBar(title: Text(widget.service.category)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SalonImage(
              assetPath: widget.service.imageAsset,
              height: 210,
              width: double.infinity,
              borderRadius: BorderRadius.circular(20),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    widget.service.name,
                    style: kDisplaySerif(size: 23),
                  ),
                ),
                Text(
                  formatPeso(widget.service.basePrice),
                  style: kDisplaySerif(size: 22, color: kSageOlive),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${widget.service.duration} • ${widget.service.longevity}',
              style: const TextStyle(
                color: kSageOlive,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.service.description,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: kCharcoal.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kSoftYellow,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: kSageOlive, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Aftercare Tip: ${widget.service.aftercareTip}',
                      style: const TextStyle(fontSize: 12.5, height: 1.35),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose Nail Shape',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: shapes.map((shape) {
                final selected = _selectedShape == shape;
                return ChoiceChip(
                  label: Text(shape),
                  selected: selected,
                  selectedColor: kDustyPink,
                  onSelected: (_) => setState(() => _selectedShape = shape),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            const Text(
              'Choose Length Tier',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_lengthTiers.length, (idx) {
                final tier = _lengthTiers[idx];
                return ChoiceChip(
                  label: Text(tier.label),
                  selected: _selectedLengthIdx == idx,
                  selectedColor: kSageOlive,
                  labelStyle: TextStyle(
                    color: _selectedLengthIdx == idx ? Colors.white : kCharcoal,
                  ),
                  onSelected: (_) => setState(() => _selectedLengthIdx = idx),
                );
              }),
            ),
            const SizedBox(height: 18),
            const Text(
              'Optional Nail Art & Removal Add-Ons',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 8),
            ...store.availableAddOns.map((addon) {
              final checked = _selectedAddOnIds.contains(addon.id);
              return CheckboxListTile(
                value: checked,
                activeColor: kSageOlive,
                contentPadding: EdgeInsets.zero,
                title: Text(addon.name, style: const TextStyle(fontSize: 14)),
                secondary: Text(
                  '+${formatPeso(addon.price)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: kSageOlive,
                  ),
                ),
                onChanged: (val) {
                  setState(() {
                    if (val == true) {
                      _selectedAddOnIds.add(addon.id);
                    } else {
                      _selectedAddOnIds.remove(addon.id);
                    }
                  });
                },
              );
            }),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Estimated Total',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  Text(
                    formatPeso(totalPrice),
                    style: kDisplaySerif(size: 22, color: kSageOlive),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => BookingFormScreen(
                          service: widget.service,
                          nailShape: _selectedShape,
                          nailLength: _lengthTiers[_selectedLengthIdx].label,
                          addOns: selectedAddOns,
                          totalPrice: totalPrice,
                        ),
                      ),
                    );
                  },
                  child: const Text('Choose Nail Tech Available Date'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BookingFormScreen extends StatefulWidget {
  final NailService service;
  final String nailShape;
  final String nailLength;
  final List<AddOnOption> addOns;
  final int totalPrice;

  const BookingFormScreen({
    super.key,
    required this.service,
    required this.nailShape,
    required this.nailLength,
    required this.addOns,
    required this.totalPrice,
  });

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  DateTime? _selectedDate;
  String? _selectedSlot;
  final _notesCtrl = TextEditingController();
  bool _agreedToDownpaymentPolicy = false;

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (_selectedDate == null || !store.isDateAvailable(_selectedDate!)) {
      for (int i = 0; i < 30; i++) {
        final candidate = today.add(Duration(days: i));
        if (store.isDateAvailable(candidate) &&
            store.getAvailableSlotsForDate(candidate).isNotEmpty) {
          _selectedDate = candidate;
          break;
        }
      }
    }

    final availableSlots = _selectedDate != null
        ? store.getAvailableSlotsForDate(_selectedDate!)
        : <String>[];

    if (_selectedSlot != null && !availableSlots.contains(_selectedSlot)) {
      _selectedSlot = null;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Schedule Appointment')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kSageOlive.withValues(alpha: 0.25)),
              ),
              child: Row(
                children: [
                  SalonImage(
                    assetPath: widget.service.imageAsset,
                    width: 62,
                    height: 62,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.service.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${widget.nailShape} • ${widget.nailLength}',
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Total: ${formatPeso(widget.totalPrice)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: kSageOlive,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              '1. Select Nail Tech Available Date',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Text(
              'Only dates opened by your Nail Technician are selectable below.',
              style: TextStyle(
                fontSize: 12,
                color: kCharcoal.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: kSageOlive.withValues(alpha: 0.2)),
              ),
              child: _selectedDate == null
                  ? const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'No open dates configured by Nail Tech yet. Please check back soon!',
                      ),
                    )
                  : CalendarDatePicker(
                      initialDate: _selectedDate!,
                      firstDate: today,
                      lastDate: today.add(const Duration(days: 60)),
                      selectableDayPredicate: (day) =>
                          store.isDateAvailable(day) &&
                          store.getAvailableSlotsForDate(day).isNotEmpty,
                      onDateChanged: (newDate) {
                        setState(() {
                          _selectedDate = newDate;
                          _selectedSlot = null;
                        });
                      },
                    ),
            ),
            const SizedBox(height: 18),
            const Text(
              '2. Available Time Slots',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 10),
            if (availableSlots.isEmpty)
              const Text('No open time slots remaining for this date.')
            else
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: availableSlots.map((slot) {
                  final isSelected = _selectedSlot == slot;
                  return ChoiceChip(
                    label: Text(slot),
                    selected: isSelected,
                    selectedColor: kSageOlive,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : kCharcoal,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => setState(() => _selectedSlot = slot),
                  );
                }).toList(),
              ),
            const SizedBox(height: 18),
            const Text(
              '3. Design Notes / Inspo Details',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'E.g., Milky white base, gold foil accent...',
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kSoftYellow,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kDustyPink),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.policy_outlined, color: kCharcoal, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Downpayment & Cancellation Policy',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '• A ₱200 downpayment is required to reserve your slot (deducted from your total bill).\n'
                    '• If you cancel your appointment, the ₱200 downpayment serves as a non-refundable cancellation fee.',
                    style: TextStyle(fontSize: 12, height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    value: _agreedToDownpaymentPolicy,
                    activeColor: kSageOlive,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text(
                      'I agree to the ₱200 downpayment & cancellation fee policy.',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onChanged: (v) =>
                        setState(() => _agreedToDownpaymentPolicy = v ?? false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedDate == null || _selectedSlot == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Please select an available date & time slot.'),
                      ),
                    );
                    return;
                  }
                  if (!_agreedToDownpaymentPolicy) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please acknowledge the ₱200 downpayment & cancellation policy.',
                        ),
                      ),
                    );
                    return;
                  }

                  final apt = store.createBooking(
                    service: widget.service,
                    nailShape: widget.nailShape,
                    nailLength: widget.nailLength,
                    addOns: widget.addOns,
                    totalPrice: widget.totalPrice,
                    date: _selectedDate!,
                    timeSlot: _selectedSlot!,
                    notes: _notesCtrl.text,
                  );

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => BookingConfirmationScreen(appointment: apt),
                    ),
                  );
                },
                child: const Text('Submit Appointment Request'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookingConfirmationScreen extends StatelessWidget {
  final Appointment appointment;
  const BookingConfirmationScreen({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final balanceDue = appointment.totalPrice - appointment.downpaymentAmount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Submitted'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: kSoftYellow,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: kSageOlive,
                size: 56,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Request Sent to Nail Tech!',
              style: kDisplaySerif(size: 24),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Reference ID: ${appointment.id}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: kSageOlive,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: kSageOlive.withValues(alpha: 0.25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SummaryRow('Service', appointment.service.name),
                  _SummaryRow(
                    'Date & Time',
                    '${formatShortDate(appointment.date)} • ${appointment.timeSlot}',
                  ),
                  _SummaryRow(
                    'Style',
                    '${appointment.nailShape} (${appointment.nailLength})',
                  ),
                  const Divider(height: 20),
                  _SummaryRow(
                    'Total Service Price',
                    formatPeso(appointment.totalPrice),
                  ),
                  _SummaryRow(
                    'Required Downpayment',
                    formatPeso(appointment.downpaymentAmount),
                  ),
                  _SummaryRow(
                    'Remaining Balance at Studio',
                    formatPeso(balanceDue),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => const ClientShell(initialIndex: 2),
                    ),
                    (_) => false,
                  );
                },
                child: const Text('Go to My Schedule'),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const ClientShell(initialIndex: 0),
                  ),
                  (_) => false,
                );
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class ClientScheduleScreen extends StatelessWidget {
  const ClientScheduleScreen({super.key});

  void _confirmCancel(
    BuildContext context,
    StudioDataStore store,
    Appointment apt,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Appointment?'),
        content: Text(
          'Cancelling ${apt.service.name} on ${formatShortDate(apt.date)} will forfeit your ₱200 downpayment as a cancellation fee.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Keep Booking'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB3261E),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              final prev = store.cancelAppointment(apt.id);
              if (prev != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text(
                      'Appointment cancelled (₱200 downpayment applied).',
                    ),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () => store.restoreAppointment(apt.id, prev),
                    ),
                  ),
                );
              }
            },
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final list = store.clientAppointments;

    return Scaffold(
      appBar: AppBar(title: const Text('My Nail Schedule')),
      body: list.isEmpty
          ? const Center(child: Text('No bookings yet. Explore services!'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, idx) {
                final apt = list[idx];
                final canCancel =
                    apt.status == AppointmentStatus.pendingApproval ||
                        apt.status == AppointmentStatus.confirmed;

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border:
                        Border.all(color: kSageOlive.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _StatusBadge(status: apt.status),
                          const Spacer(),
                          Text(
                            apt.id,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        apt.service.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${formatShortDate(apt.date)} • ${apt.timeSlot}',
                        style: const TextStyle(
                          color: kSageOlive,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${apt.nailShape} • ${apt.nailLength} • Total ${formatPeso(apt.totalPrice)}',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                      if (apt.techResponseNote != null) ...[
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: kCreamBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            apt.techResponseNote!,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                      if (canCancel) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                _confirmCancel(context, store, apt),
                            icon: const Icon(Icons.close_rounded, size: 16),
                            label: const Text('Cancel Appointment'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFB3261E),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final AppointmentStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    late String text;
    late Color bg;
    late Color fg;

    switch (status) {
      case AppointmentStatus.pendingApproval:
        text = 'Pending Tech Approval';
        bg = kSoftYellow;
        fg = const Color(0xFF7A5900);
      case AppointmentStatus.confirmed:
        text = 'Confirmed';
        bg = kSageOlive.withValues(alpha: 0.16);
        fg = kSageOlive;
      case AppointmentStatus.completed:
        text = 'Completed';
        bg = Colors.blueGrey.withValues(alpha: 0.14);
        fg = Colors.blueGrey;
      case AppointmentStatus.cancelled:
        text = 'Cancelled';
        bg = const Color(0xFFB3261E).withValues(alpha: 0.12);
        fg = const Color(0xFFB3261E);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}

class ClientProfileScreen extends StatefulWidget {
  const ClientProfileScreen({super.key});

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _allergyCtrl;
  late String _shape;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final store = StudioScope.of(context);
      _nameCtrl = TextEditingController(text: store.clientName);
      _phoneCtrl = TextEditingController(text: store.clientPhone);
      _allergyCtrl = TextEditingController(text: store.allergyNotes);
      _shape = store.preferredShape;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _allergyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Client Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kSageOlive, Color(0xFF5D6851)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Claw Rewards Card',
                        style: kDisplaySerif(size: 19, color: Colors.white),
                      ),
                      const Spacer(),
                      Text(
                        '${store.loyaltyStamps} / 8 Stamps',
                        style: const TextStyle(
                          color: kSoftYellow,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Complete 8 nail sessions to unlock ₱300 off bespoke nail art!',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(8, (idx) {
                      final earned = idx < store.loyaltyStamps;
                      return CircleAvatar(
                        radius: 16,
                        backgroundColor: earned ? kDustyPink : Colors.white24,
                        child: Icon(
                          earned ? Icons.spa_rounded : Icons.circle_outlined,
                          size: 16,
                          color: earned ? kCharcoal : Colors.white70,
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneCtrl,
              decoration: const InputDecoration(labelText: 'Mobile Number'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _shape,
              decoration:
                  const InputDecoration(labelText: 'Preferred Nail Shape'),
              items: ['Almond', 'Coffin', 'Squoval', 'Stiletto', 'Round']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => setState(() => _shape = v ?? 'Almond'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _allergyCtrl,
              decoration: const InputDecoration(
                labelText: 'Cuticle / Sensitivity Notes',
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () {
                store.updateClientProfile(
                  name: _nameCtrl.text,
                  phone: _phoneCtrl.text,
                  preferredShape: _shape,
                  allergyNotes: _allergyCtrl.text,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile preferences saved!')),
                );
              },
              child: const Text('Save Preferences'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {
                store.signOut();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const AuthScreen()),
                  (_) => false,
                );
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }
}

class NailTechShell extends StatefulWidget {
  const NailTechShell({super.key});

  @override
  State<NailTechShell> createState() => _NailTechShellState();
}

class _NailTechShellState extends State<NailTechShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      NailTechBookingsTab(),
      NailTechCalendarTab(),
      NailTechSalesExpensesTab(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: Colors.white,
        indicatorColor: kSageOlive.withValues(alpha: 0.25),
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check_rounded, color: kSageOlive),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_calendar_outlined),
            selectedIcon: Icon(Icons.edit_calendar_rounded, color: kSageOlive),
            label: 'Calendar Slots',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded, color: kSageOlive),
            label: 'Monthly Profit',
          ),
        ],
      ),
    );
  }
}

class NailTechBookingsTab extends StatelessWidget {
  const NailTechBookingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final currentMonthKey = formatMonthKey(DateTime.now());
    final monthlyClients = store.clientCountForMonth(currentMonthKey);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Studio Bookings Queue'),
        actions: [
          IconButton(
            tooltip: 'Log Out',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () {
              store.signOut();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const AuthScreen()),
                (_) => false,
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kSoftYellow,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(Icons.people_alt_rounded, color: kSageOlive, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$currentMonthKey Client Count',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                      Text(
                        '$monthlyClients total clients served/booked this month',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...store.appointments.map((apt) {
            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: kSageOlive.withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _StatusBadge(status: apt.status),
                      const Spacer(),
                      Text(
                        formatPeso(apt.totalPrice),
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: kSageOlive,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${apt.clientName} • ${apt.service.name}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${formatShortDate(apt.date)} at ${apt.timeSlot} • ${apt.nailShape}',
                    style: const TextStyle(fontSize: 12.5),
                  ),
                  if (apt.notes.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Note: ${apt.notes}',
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: kCharcoal.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  if (apt.status == AppointmentStatus.pendingApproval)
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => store.updateAppointmentStatus(
                              apt.id,
                              AppointmentStatus.cancelled,
                              techNote: 'Declined by Nail Tech.',
                            ),
                            child: const Text('Decline'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => store.updateAppointmentStatus(
                              apt.id,
                              AppointmentStatus.confirmed,
                              techNote:
                                  'Confirmed by Nail Tech. ₱200 downpayment verified.',
                            ),
                            child: const Text('Confirm'),
                          ),
                        ),
                      ],
                    )
                  else if (apt.status == AppointmentStatus.confirmed)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => store.updateAppointmentStatus(
                          apt.id,
                          AppointmentStatus.completed,
                          techNote: 'Session completed!',
                        ),
                        icon: const Icon(Icons.task_alt_rounded, size: 18),
                        label: const Text('Mark Session Completed'),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class NailTechCalendarTab extends StatefulWidget {
  const NailTechCalendarTab({super.key});

  @override
  State<NailTechCalendarTab> createState() => _NailTechCalendarTabState();
}

class _NailTechCalendarTabState extends State<NailTechCalendarTab> {
  DateTime _selectedDay = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );

  final List<String> _standardSlots = const [
    '10:00 AM',
    '12:30 PM',
    '01:30 PM',
    '03:00 PM',
    '04:30 PM',
    '05:30 PM',
  ];

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final configured = store.getAllConfiguredSlotsForDate(_selectedDay);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Open Calendar')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: kSageOlive.withValues(alpha: 0.2)),
              ),
              child: CalendarDatePicker(
                initialDate: _selectedDay,
                firstDate: today,
                lastDate: today.add(const Duration(days: 90)),
                onDateChanged: (d) => setState(() => _selectedDay = d),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Slots for ${formatShortDate(_selectedDay)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => store.openFullDayForTech(_selectedDay),
                  child: const Text('Open Day'),
                ),
                TextButton(
                  onPressed: () => store.closeFullDayForTech(_selectedDay),
                  child: const Text('Close Day'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _standardSlots.map((slot) {
                final isOpen = configured.contains(slot);
                return FilterChip(
                  label: Text(slot),
                  selected: isOpen,
                  selectedColor: kSageOlive,
                  checkmarkColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isOpen ? Colors.white : kCharcoal,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => store.toggleTechSlot(_selectedDay, slot),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class NailTechSalesExpensesTab extends StatefulWidget {
  const NailTechSalesExpensesTab({super.key});

  @override
  State<NailTechSalesExpensesTab> createState() =>
      _NailTechSalesExpensesTabState();
}

class _NailTechSalesExpensesTabState extends State<NailTechSalesExpensesTab> {
  String _selectedMonth = formatMonthKey(DateTime.now());

  void _showAddMonthDialog(BuildContext context, StudioDataStore store) {
    final monthCtrl = TextEditingController();
    final weeklyCtrl = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Tracked Month'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: monthCtrl,
              decoration: const InputDecoration(
                labelText: 'Month Label (e.g. Jan 2027)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: weeklyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Initial Weekly Profit (₱)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final label = monthCtrl.text.trim();
              if (label.isNotEmpty) {
                store.addCustomMonth(
                  label,
                  initialWeeklyProfit: int.tryParse(weeklyCtrl.text) ?? 0,
                );
                setState(() => _selectedMonth = label);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add Month'),
          ),
        ],
      ),
    );
  }

  void _showEditMonthlyStatsDialog(
    BuildContext context,
    StudioDataStore store,
  ) {
    final current = store.getSummaryForMonth(_selectedMonth);
    final weeklyCtrl =
        TextEditingController(text: current.weeklyProfit.toString());
    final extraClientsCtrl =
        TextEditingController(text: current.extraClients.toString());

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit $_selectedMonth Stats'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: weeklyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Weekly Profit (₱)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: extraClientsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Additional Walk-In Clients',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              store.updateMonthlySummary(
                _selectedMonth,
                weeklyProfit: int.tryParse(weeklyCtrl.text) ?? 0,
                extraClients: int.tryParse(extraClientsCtrl.text) ?? 0,
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }

  void _showLogExpenseDialog(BuildContext context, StudioDataStore store) {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Log Expense ($_selectedMonth)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Expense Item (e.g. Sabon, Gel Polish, Kuryente)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount (₱)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final amt = int.tryParse(amountCtrl.text) ?? 0;
              if (titleCtrl.text.trim().isNotEmpty && amt > 0) {
                store.addExpense(
                  title: titleCtrl.text,
                  amount: amt,
                  monthKey: _selectedMonth,
                );
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save Expense'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StudioScope.of(context);
    final months = store.trackedMonths;
    if (!months.contains(_selectedMonth) && months.isNotEmpty) {
      _selectedMonth = months.first;
    }

    final gross = store.grossRevenueForMonth(_selectedMonth);
    final expensesTotal = store.totalExpensesForMonth(_selectedMonth);
    final netProfit = store.netProfitForMonth(_selectedMonth);
    final weeklyProfit = store.weeklyProfitForMonth(_selectedMonth);
    final clientCount = store.clientCountForMonth(_selectedMonth);
    final monthExpenses = store.expensesForMonth(_selectedMonth);

    return Scaffold(
      appBar: AppBar(title: const Text('Sales, Weekly Profit & Expenses')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...months.map((m) {
                    final selected = m == _selectedMonth;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(m),
                        selected: selected,
                        selectedColor: kSageOlive,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : kCharcoal,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) => setState(() => _selectedMonth = m),
                      ),
                    );
                  }),
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('+ Add Month'),
                    backgroundColor: kSoftYellow,
                    onPressed: () => _showAddMonthDialog(context, store),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: kSageOlive.withValues(alpha: 0.25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '$_selectedMonth Overview',
                        style: kDisplaySerif(size: 19),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Edit Weekly Profit & Clients',
                        icon: const Icon(Icons.edit_outlined, color: kSageOlive),
                        onPressed: () =>
                            _showEditMonthlyStatsDialog(context, store),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _MetricTile(
                          label: 'Monthly Net Profit',
                          value: formatPeso(netProfit),
                          accent: kSageOlive,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetricTile(
                          label: 'Weekly Profit',
                          value: formatPeso(weeklyProfit),
                          accent: kCharcoal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _MetricTile(
                          label: 'Total Clients',
                          value: '$clientCount clients',
                          accent: kCharcoal,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetricTile(
                          label: 'Expenses Logged',
                          value: formatPeso(expensesTotal),
                          accent: const Color(0xFFB3261E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Gross Sales (incl. cancellation fees): ${formatPeso(gross)}',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Clients & Profit Across Months',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 92,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: months.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, idx) {
                  final m = months[idx];
                  return Container(
                    width: 145,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: m == _selectedMonth ? kSoftYellow : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: kSageOlive.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          m,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${store.clientCountForMonth(m)} clients',
                          style: const TextStyle(fontSize: 12),
                        ),
                        Text(
                          formatPeso(store.netProfitForMonth(m)),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: kSageOlive,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Text(
                  'Studio Expenses',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () => _showLogExpenseDialog(context, store),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Log Expense'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (monthExpenses.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text('No expenses logged for this month yet.'),
              )
            else
              ...monthExpenses.map((exp) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: kSageOlive.withValues(alpha: 0.16)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.receipt_long_outlined,
                        color: kSageOlive,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exp.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13.5,
                              ),
                            ),
                            Text(
                              formatShortDate(exp.date),
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '-${formatPeso(exp.amount)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFB3261E),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline_rounded, size: 19),
                        onPressed: () => store.deleteExpense(exp.id),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kCreamBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11.5, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15.5,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

