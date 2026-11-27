import 'package:flutter/material.dart';

// Entry point of the Shobe.claws Nail Salon Booking & Studio Management System
void main() {
  runApp(const ShobeClawsApp());
}

// ============================================================================
// DATA MODELS (Accounts, Services, Appointments, Custom Months & Expenses)
// ============================================================================

/// Represents a registered Client account.
class ClientAccount {
  String name;
  String email;
  String password;
  String phone;
  String preferredShape;
  String allergies;
  int loyaltyStamps;

  ClientAccount({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    this.preferredShape = 'Almond',
    this.allergies = 'None',
    this.loyaltyStamps = 0,
  });
}

/// Represents a registered Nail Tech account.
class NailTechAccount {
  String name;
  String email;
  String password;
  String specialty;

  NailTechAccount({
    required this.name,
    required this.email,
    required this.password,
    this.specialty = 'BIAB & Soft Gel Specialist',
  });
}

/// Represents a nail service with longevity info and aftercare tips.
class NailService {
  final String id;
  final String name;
  final String category;
  final String longevityBadge;
  final double basePrice;
  final String duration;
  final String inclusion;
  final String description;
  final List<String> aftercareTips;
  final String imagePath;

  const NailService({
    required this.id,
    required this.name,
    required this.category,
    required this.longevityBadge,
    required this.basePrice,
    required this.duration,
    required this.inclusion,
    required this.description,
    required this.aftercareTips,
    required this.imagePath,
  });
}

/// Represents a booked nail appointment tagged with a month key for reporting.
class Appointment {
  final String id;
  final String clientEmail;
  final String clientName;
  final String serviceName;
  final String nailShape;
  final String nailLength;
  final String date; // YYYY-MM-DD
  final String monthKey; // e.g., 'Nov 2026', 'Dec 2026'
  final String time;
  final List<String> addOns;
  final double totalPrice;
  final double downpaymentPaid;
  final String notes;
  String status; // 'Pending Tech Approval', 'Confirmed', 'Declined', 'Canceled'

  Appointment({
    required this.id,
    required this.clientEmail,
    required this.clientName,
    required this.serviceName,
    required this.nailShape,
    required this.nailLength,
    required this.date,
    required this.monthKey,
    required this.time,
    required this.addOns,
    required this.totalPrice,
    this.downpaymentPaid = 200,
    required this.notes,
    this.status = 'Pending Tech Approval',
  });
}

/// Represents ANY studio expense (supplies, soap, electricity, rent, etc.).
class StudioExpense {
  final String id;
  final String itemDescription;
  final double amount;
  final String monthKey;
  final String dateLogged;

  StudioExpense({
    required this.id,
    required this.itemDescription,
    required this.amount,
    required this.monthKey,
    required this.dateLogged,
  });
}

/// Represents a user-created Month Record with editable Weekly Profit & Client count.
class MonthlyFinanceRecord {
  final String monthName; // e.g. 'Nov 2026', 'Feb 2027'
  double weeklyProfit; // Editable weekly profit target/actual
  int manualClientAdjustment; // Extra walk-in clients outside app bookings

  MonthlyFinanceRecord({
    required this.monthName,
    this.weeklyProfit = 0,
    this.manualClientAdjustment = 0,
  });
}

/// Represents an in-app notification for confirmations and appointment-day alerts.
class AppNotification {
  final String id;
  final String recipientEmail;
  final String title;
  final String body;
  final String timestamp;
  final bool isReminder;
  bool isRead;

  AppNotification({
    required this.id,
    required this.recipientEmail,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isReminder = false,
    this.isRead = false,
  });
}

// ============================================================================
// CENTRALIZED STUDIO DATA STORE
// ============================================================================

class StudioDataStore extends ChangeNotifier {
  // Registered Client Accounts
  final List<ClientAccount> registeredClients = [
    ClientAccount(
      name: 'Angela Reyes',
      email: 'angela@shobeclaws.ph',
      password: 'password123',
      phone: '0917-555-0192',
      preferredShape: 'Almond',
      allergies: 'None',
      loyaltyStamps: 3,
    ),
    ClientAccount(
      name: 'Bianca Cruz',
      email: 'bianca@gmail.com',
      password: 'password123',
      phone: '0918-444-1122',
      preferredShape: 'Coffin',
      allergies: 'Sensitive cuticles',
      loyaltyStamps: 1,
    ),
  ];

  // Registered Nail Tech Accounts
  final List<NailTechAccount> registeredTechs = [
    NailTechAccount(
      name: 'Nail Tech Shobe',
      email: 'tech@shobeclaws.ph',
      password: 'admin123',
      specialty: 'Founder • BIAB & Soft Gel Specialist',
    ),
  ];

  final String studioTechInviteCode = 'SHOBE2026';

  // Custom Month Records (Nail Tech can manually add more months & edit weekly profit!)
  final List<MonthlyFinanceRecord> customMonths = [
    MonthlyFinanceRecord(
      monthName: 'Nov 2026',
      weeklyProfit: 1850,
      manualClientAdjustment: 5, // e.g., 5 walk-in + 3 app = 8 clients
    ),
    MonthlyFinanceRecord(
      monthName: 'Dec 2026',
      weeklyProfit: 2400,
      manualClientAdjustment: 2,
    ),
  ];

  // Nail Tech Calendar Availability ('YYYY-MM-DD' -> Open Time Slots)
  final Map<String, List<String>> techCalendarSlots = {
    '2026-11-28': ['10:00 AM', '1:00 PM', '4:00 PM'],
    '2026-11-29': ['10:00 AM', '2:00 PM'],
    '2026-11-30': ['11:00 AM', '2:00 PM', '5:00 PM'],
    '2026-12-01': ['10:00 AM', '1:30 PM', '4:30 PM'],
    '2026-12-02': ['10:00 AM', '1:00 PM', '4:00 PM'],
    '2026-12-05': ['10:00 AM', '1:00 PM', '4:00 PM'],
  };

  // Free-Text Studio Expenses
  final List<StudioExpense> expenses = [
    StudioExpense(
      id: 'EXP-1',
      itemDescription: 'Sabon (Antibacterial Hand Wash)',
      amount: 100,
      monthKey: 'Nov 2026',
      dateLogged: '2026-11-20',
    ),
    StudioExpense(
      id: 'EXP-2',
      itemDescription: 'Studio Electricity Bill Share',
      amount: 850,
      monthKey: 'Nov 2026',
      dateLogged: '2026-11-22',
    ),
    StudioExpense(
      id: 'EXP-3',
      itemDescription: 'BIAB Builder Gel & Top Coat Restock',
      amount: 650,
      monthKey: 'Nov 2026',
      dateLogged: '2026-11-25',
    ),
    StudioExpense(
      id: 'EXP-4',
      itemDescription: 'Soft Gel Tips & Nail Art Chrome Set',
      amount: 550,
      monthKey: 'Dec 2026',
      dateLogged: '2026-12-01',
    ),
  ];

  // Appointments
  final List<Appointment> appointments = [
    Appointment(
      id: 'APT-101',
      clientEmail: 'angela@shobeclaws.ph',
      clientName: 'Angela Reyes',
      serviceName: 'BIAB',
      nailShape: 'Almond',
      nailLength: 'Short',
      date: '2026-11-28',
      monthKey: 'Nov 2026',
      time: '2:00 PM',
      addOns: ['French Tip (+₱100)'],
      totalPrice: 700,
      downpaymentPaid: 200,
      notes: 'Sheer nude base with burgundy French tip',
      status: 'Confirmed',
    ),
    Appointment(
      id: 'APT-102',
      clientEmail: 'bianca@gmail.com',
      clientName: 'Bianca Cruz',
      serviceName: 'Gel Extension',
      nailShape: 'Coffin',
      nailLength: 'Medium (+₱100)',
      date: '2026-11-24',
      monthKey: 'Nov 2026',
      time: '1:00 PM',
      addOns: ['Nail Art (+₱200)'],
      totalPrice: 1500,
      downpaymentPaid: 200,
      notes: '3D flower inspo on ring fingers',
      status: 'Confirmed',
    ),
    Appointment(
      id: 'APT-103',
      clientEmail: 'angela@shobeclaws.ph',
      clientName: 'Angela Reyes',
      serviceName: 'Gel Manicure',
      nailShape: 'Almond',
      nailLength: 'Short',
      date: '2026-11-15',
      monthKey: 'Nov 2026',
      time: '10:00 AM',
      addOns: [],
      totalPrice: 500,
      downpaymentPaid: 200,
      notes: 'Clean rosy nude shade',
      status: 'Confirmed',
    ),
    Appointment(
      id: 'APT-104',
      clientEmail: 'bianca@gmail.com',
      clientName: 'Bianca Cruz',
      serviceName: 'Gel Extension',
      nailShape: 'Coffin',
      nailLength: 'Long (+₱200)',
      date: '2026-12-05',
      monthKey: 'Dec 2026',
      time: '1:00 PM',
      addOns: ['Soak-Off Removal (+₱150)', 'Nail Art (+₱200)'],
      totalPrice: 1750,
      downpaymentPaid: 200,
      notes: 'Holiday chrome & pearl set',
      status: 'Pending Tech Approval',
    ),
  ];

  // Notifications List
  final List<AppNotification> notifications = [
    AppNotification(
      id: 'NOTIF-1',
      recipientEmail: 'angela@shobeclaws.ph',
      title: '⏰ Appointment Reminder Today!',
      body:
          'Hi Angela! Friendly reminder for your confirmed BIAB session today (2026-11-28) at 2:00 PM. Please arrive 10 mins early.',
      timestamp: '8:00 AM • Today',
      isReminder: true,
    ),
    AppNotification(
      id: 'NOTIF-2',
      recipientEmail: 'angela@shobeclaws.ph',
      title: '✅ Booking Confirmed by Nail Tech',
      body:
          'Nail Tech Shobe confirmed your BIAB appointment. Your ₱200 downpayment is recorded.',
      timestamp: 'Yesterday',
    ),
  ];

  // Catalog of Nail Services
  final List<NailService> services = const [
    NailService(
      id: 'srv_1',
      name: 'Gel Manicure',
      category: 'Gel',
      longevityBadge: 'Lasts 2–3 Weeks',
      basePrice: 500,
      duration: '1–1.5 hours',
      inclusion: 'Dry Cuticle Care + Prep + Gel Polish',
      description:
          'High-gloss UV/LED cured gel polish on natural nails for vibrant, chip-free shine without drying time.',
      aftercareTips: [
        'Iwasang ibabad nang matagal sa mainit na tubig sa unang 24 oras.',
        'Maglagay ng cuticle oil araw-araw para hindi mag-dry ang gilid ng kuko.',
        'Magsuot ng gloves kapag naghuhugas ng pinggan o gumagamit ng matapang na sabon.',
      ],
      imagePath: 'assets/images/gel_manicure.jpg',
    ),
    NailService(
      id: 'srv_2',
      name: 'Gel Extension',
      category: 'Extensions',
      longevityBadge: 'Lasts 3–4 Weeks',
      basePrice: 1200,
      duration: '2–2.5 hours',
      inclusion: 'Soft Gel Full-Cover Tips + Shaping + Gel Color',
      description:
          'Lightweight, flexible soft gel extensions sculpted to your dream length and shape without damaging natural nails.',
      aftercareTips: [
        'Gamitin ang dulo ng daliri (pads) at huwag ang dulo ng kuko sa pagbubukas ng lata o packages.',
        'Iwasang kutkutin o hilahin ang extensions—magpa-book ng proper Soak-Off Removal.',
        'Mag-apply ng cuticle oil gabi-gabi para mapanatiling flexible ang soft gel.',
      ],
      imagePath: 'assets/images/gel_extension.jpg',
    ),
    NailService(
      id: 'srv_3',
      name: 'Nail Art',
      category: 'Art',
      longevityBadge: 'Lasts 3 Weeks',
      basePrice: 800,
      duration: '1.5–2 hours',
      inclusion: 'Base Gel + Hand-Painted Art / 3D Charms',
      description:
          'Bespoke minimalist, aura, chrome, or 3D floral nail art sealed with scratch-resistant tempered top coat.',
      aftercareTips: [
        'Iwasang ikaskas ang 3D charms o chrome finish sa matitigas na bagay.',
        'Huwag gumamit ng regular acetone sa ibabaw ng nail art.',
        'Magpa-recoat o refill pagkatapos ng 3 linggo para manatiling makintab.',
      ],
      imagePath: 'assets/images/nail_art.jpg',
    ),
    NailService(
      id: 'srv_4',
      name: 'BIAB',
      category: 'BIAB',
      longevityBadge: 'Best Seller • Lasts 3–4 Weeks',
      basePrice: 600,
      duration: '2–3 hours',
      inclusion: 'Russian Cuticle Prep + Builder In A Bottle',
      description:
          'Builder In A Bottle strengthens weak, thin, or brittle natural nails so they grow long and healthy without breaking.',
      aftercareTips: [
        'Perfect para sa nagpapahaba ng natural nails—iwasan ang pagkagat o pagbaluktot ng kuko.',
        'Panatilihing moisturized ang cuticles gamit ang cuticle oil 2x a day.',
        'Magpa-infill o removal tuwing 3–4 weeks para balance pa rin ang apex ng kuko.',
      ],
      imagePath: 'assets/images/biab.jpg',
    ),
  ];

  static String monthKeyFromIso(String isoDate) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final parts = isoDate.split('-');
    if (parts.length < 2) return 'Nov 2026';
    final year = parts[0];
    final monthIdx = (int.tryParse(parts[1]) ?? 11) - 1;
    return '${months[monthIdx.clamp(0, 11)]} $year';
  }

  // Register a new Client Account
  String? registerClient({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String preferredShape,
  }) {
    final exists = registeredClients
        .any((c) => c.email.toLowerCase() == email.trim().toLowerCase());
    if (exists) {
      return 'Email is already registered as a Client. Please sign in.';
    }
    registeredClients.add(
      ClientAccount(
        name: name.trim(),
        email: email.trim(),
        password: password,
        phone: phone.trim(),
        preferredShape: preferredShape,
      ),
    );
    notifyListeners();
    return null;
  }

  // Register a new Nail Tech Account
  String? registerNailTech({
    required String name,
    required String email,
    required String password,
    required String specialty,
    required String inviteCode,
  }) {
    if (inviteCode.trim().toUpperCase() != studioTechInviteCode) {
      return 'Invalid Studio Invite Code. Ask the salon owner for the Nail Tech code.';
    }
    final exists = registeredTechs
        .any((t) => t.email.toLowerCase() == email.trim().toLowerCase());
    if (exists) {
      return 'Email is already registered as a Nail Tech.';
    }
    registeredTechs.add(
      NailTechAccount(
        name: name.trim(),
        email: email.trim(),
        password: password,
        specialty: specialty.trim().isEmpty ? 'Nail Artist' : specialty.trim(),
      ),
    );
    notifyListeners();
    return null;
  }

  ClientAccount? loginClient(String email, String password) {
    try {
      return registeredClients.firstWhere(
        (c) =>
            c.email.toLowerCase() == email.trim().toLowerCase() &&
            c.password == password,
      );
    } catch (_) {
      return null;
    }
  }

  NailTechAccount? loginNailTech(String email, String password) {
    try {
      return registeredTechs.firstWhere(
        (t) =>
            t.email.toLowerCase() == email.trim().toLowerCase() &&
            t.password == password,
      );
    } catch (_) {
      return null;
    }
  }

  void addAppointment(Appointment apt) {
    appointments.insert(0, apt);
    techCalendarSlots[apt.date]?.remove(apt.time);
    ensureMonthExists(apt.monthKey);
    notifications.insert(
      0,
      AppNotification(
        id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
        recipientEmail: apt.clientEmail,
        title: '📩 Booking Request Submitted',
        body:
            'Your ${apt.serviceName} request on ${apt.date} at ${apt.time} (₱200 downpayment recorded) is awaiting Nail Tech confirmation.',
        timestamp: 'Just now',
      ),
    );
    notifyListeners();
  }

  void updateAppointmentStatus(String id, String newStatus) {
    final idx = appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final apt = appointments[idx];
    apt.status = newStatus;

    if (newStatus == 'Confirmed') {
      final clientIdx = registeredClients
          .indexWhere((c) => c.email.toLowerCase() == apt.clientEmail.toLowerCase());
      if (clientIdx != -1) {
        registeredClients[clientIdx].loyaltyStamps =
            (registeredClients[clientIdx].loyaltyStamps + 1).clamp(0, 5);
      }
      notifications.insert(
        0,
        AppNotification(
          id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
          recipientEmail: apt.clientEmail,
          title: '✅ Appointment Confirmed by Nail Tech!',
          body:
              'Your ${apt.serviceName} on ${apt.date} at ${apt.time} is confirmed! See you at Shobe.claws.',
          timestamp: 'Just now',
        ),
      );
      notifications.insert(
        0,
        AppNotification(
          id: 'REM-${DateTime.now().millisecondsSinceEpoch}',
          recipientEmail: apt.clientEmail,
          title: '🔔 Same-Day Reminder Scheduled',
          body:
              'Automatic reminder set for ${apt.date} before your ${apt.time} appointment.',
          timestamp: 'Scheduled',
          isReminder: true,
        ),
      );
    } else if (newStatus == 'Declined') {
      techCalendarSlots[apt.date]?.add(apt.time);
      notifications.insert(
        0,
        AppNotification(
          id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
          recipientEmail: apt.clientEmail,
          title: '❌ Slot Unavailable',
          body:
              'Your requested slot on ${apt.date} (${apt.time}) was declined. Please choose another available date.',
          timestamp: 'Just now',
        ),
      );
    }
    notifyListeners();
  }

  void cancelAppointment(String id) {
    final idx = appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final apt = appointments[idx];
    apt.status = 'Canceled';
    techCalendarSlots[apt.date]?.add(apt.time);
    notifications.insert(
      0,
      AppNotification(
        id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
        recipientEmail: apt.clientEmail,
        title: '⚠️ Appointment Canceled',
        body:
            'Your ${apt.serviceName} booking on ${apt.date} was canceled. Per studio policy, the ₱200 downpayment serves as the cancellation fee.',
        timestamp: 'Just now',
      ),
    );
    notifyListeners();
  }

  void restoreCanceledAppointment(String id) {
    final idx = appointments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final apt = appointments[idx];
    apt.status = 'Pending Tech Approval';
    techCalendarSlots[apt.date]?.remove(apt.time);
    notifyListeners();
  }

  void toggleCalendarSlot(String isoDate, String slot) {
    final slots = techCalendarSlots[isoDate] ?? [];
    if (slots.contains(slot)) {
      slots.remove(slot);
    } else {
      slots.add(slot);
    }
    techCalendarSlots[isoDate] = slots;
    notifyListeners();
  }

  // Ensure a month record exists
  void ensureMonthExists(String monthName) {
    final exists = customMonths
        .any((m) => m.monthName.toLowerCase() == monthName.trim().toLowerCase());
    if (!exists && monthName.trim().isNotEmpty) {
      customMonths.add(MonthlyFinanceRecord(monthName: monthName.trim()));
    }
  }

  // Manually add a new month chosen by Nail Tech
  String? addCustomMonth(String monthName, double initialWeeklyProfit) {
    final trimmed = monthName.trim();
    if (trimmed.isEmpty) return 'Please enter a month name.';
    final exists = customMonths
        .any((m) => m.monthName.toLowerCase() == trimmed.toLowerCase());
    if (exists) return 'This month already exists in your tracker.';
    customMonths.add(
      MonthlyFinanceRecord(
        monthName: trimmed,
        weeklyProfit: initialWeeklyProfit,
        manualClientAdjustment: 0,
      ),
    );
    notifyListeners();
    return null;
  }

  // Edit Weekly Profit & Extra Walk-In Clients for a specific month
  void updateMonthWeeklyProfitAndClients({
    required String monthName,
    required double newWeeklyProfit,
    required int walkInClients,
  }) {
    final idx = customMonths
        .indexWhere((m) => m.monthName.toLowerCase() == monthName.toLowerCase());
    if (idx != -1) {
      customMonths[idx].weeklyProfit = newWeeklyProfit;
      customMonths[idx].manualClientAdjustment = walkInClients;
      notifyListeners();
    }
  }

  // Log ANY Free-Text Expense
  void addFreeTextExpense({
    required String description,
    required double amount,
    required String monthKey,
  }) {
    final now = DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    ensureMonthExists(monthKey);
    expenses.insert(
      0,
      StudioExpense(
        id: 'EXP-${now.millisecondsSinceEpoch}',
        itemDescription: description.trim(),
        amount: amount,
        monthKey: monthKey,
        dateLogged: dateStr,
      ),
    );
    notifyListeners();
  }

  void deleteExpense(String id) {
    expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  // Getters for Monthly Reports
  List<String> get userCreatedMonths =>
      customMonths.map((m) => m.monthName).toList();

  MonthlyFinanceRecord getMonthRecord(String monthName) {
    return customMonths.firstWhere(
      (m) => m.monthName.toLowerCase() == monthName.toLowerCase(),
      orElse: () => MonthlyFinanceRecord(monthName: monthName),
    );
  }

  int totalClientsForMonth(String monthKey) {
    final appClients = appointments
        .where((a) =>
            a.status == 'Confirmed' &&
            a.monthKey.toLowerCase() == monthKey.toLowerCase())
        .length;
    final walkIns = getMonthRecord(monthKey).manualClientAdjustment;
    return appClients + walkIns;
  }

  double salesForMonth(String monthKey) {
    return appointments
        .where((a) =>
            a.status == 'Confirmed' &&
            a.monthKey.toLowerCase() == monthKey.toLowerCase())
        .fold(0.0, (sum, a) => sum + a.totalPrice);
  }

  double expensesForMonth(String monthKey) {
    return expenses
        .where((e) => e.monthKey.toLowerCase() == monthKey.toLowerCase())
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  double netProfitForMonth(String monthKey) {
    return salesForMonth(monthKey) - expensesForMonth(monthKey);
  }
}

// ============================================================================
// ROOT APP WIDGET & BOUTIQUE SALON TYPOGRAPHY THEME
// ============================================================================

class ShobeClawsApp extends StatefulWidget {
  const ShobeClawsApp({super.key});

  static const Color sageGreen = Color(0xFF8E9B74);
  static const Color creamBg = Color(0xFFFDFBF4);
  static const Color softYellowCard = Color(0xFFFBF3D5);
  static const Color dustyPink = Color(0xFFD9B6B6);
  static const Color darkOlive = Color(0xFF424836);

  static TextStyle brandTitleStyle({double size = 28, Color color = darkOlive}) {
    return TextStyle(
      fontFamily: 'Georgia',
      fontSize: size,
      fontWeight: FontWeight.w700,
      fontStyle: FontStyle.italic,
      letterSpacing: 0.6,
      color: color,
    );
  }

  static TextStyle sectionSerifStyle({double size = 18, Color color = darkOlive}) {
    return TextStyle(
      fontFamily: 'Georgia',
      fontSize: size,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.3,
      color: color,
    );
  }

  @override
  State<ShobeClawsApp> createState() => _ShobeClawsAppState();
}

class _ShobeClawsAppState extends State<ShobeClawsApp> {
  final StudioDataStore _store = StudioDataStore();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        return MaterialApp(
          title: 'Shobe.claws',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: ShobeClawsApp.creamBg,
            colorScheme: ColorScheme.fromSeed(
              seedColor: ShobeClawsApp.sageGreen,
              primary: ShobeClawsApp.sageGreen,
              secondary: ShobeClawsApp.dustyPink,
              surface: ShobeClawsApp.creamBg,
            ),
            textTheme: const TextTheme(
              bodyMedium: TextStyle(
                fontFamily: 'Trebuchet MS',
                letterSpacing: 0.2,
                color: Color(0xFF2F3327),
              ),
              titleMedium: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w700,
              ),
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: ShobeClawsApp.creamBg,
              foregroundColor: ShobeClawsApp.darkOlive,
              elevation: 0,
              centerTitle: false,
              titleTextStyle: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.4,
                color: ShobeClawsApp.darkOlive,
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: ShobeClawsApp.sageGreen,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: const TextStyle(
                  fontFamily: 'Trebuchet MS',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: ShobeClawsApp.sageGreen.withOpacity(0.4)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: ShobeClawsApp.sageGreen.withOpacity(0.4)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: ShobeClawsApp.sageGreen, width: 1.8),
              ),
            ),
          ),
          home: SplashScreen(store: _store),
        );
      },
    );
  }
}

Widget buildNailImage(String path, {double? width, double? height}) {
  return Image.asset(
    path,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        width: width,
        height: height,
        color: ShobeClawsApp.dustyPink.withOpacity(0.45),
        child: const Icon(Icons.spa_outlined, color: ShobeClawsApp.darkOlive, size: 30),
      );
    },
  );
}

// ============================================================================
// SCREEN 1: SPLASH SCREEN
// ============================================================================

class SplashScreen extends StatefulWidget {
  final StudioDataStore store;
  const SplashScreen({super.key, required this.store});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => AuthScreen(store: widget.store)),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          buildNailImage('assets/images/splash_nails.jpg'),
          Container(color: Colors.black.withOpacity(0.22)),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 175,
                  height: 175,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ShobeClawsApp.dustyPink.withOpacity(0.92),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'Shobe.\nclaws',
                      textAlign: TextAlign.center,
                      style: ShobeClawsApp.brandTitleStyle(size: 30).copyWith(height: 1.05),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const CircularProgressIndicator(color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SCREEN 2: AUTH SCREEN (Sign In & Sign Up for BOTH Client and Nail Tech)
// ============================================================================

class AuthScreen extends StatefulWidget {
  final StudioDataStore store;
  const AuthScreen({super.key, required this.store});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isSignUp = false;
  bool _isNailTechRole = false;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _specialtyController = TextEditingController();
  final _inviteCodeController = TextEditingController();
  final _emailController = TextEditingController(text: 'angela@shobeclaws.ph');
  final _passwordController = TextEditingController(text: 'password123');
  String _signupShape = 'Almond';
  bool _obscurePassword = true;
  String? _authError;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _specialtyController.dispose();
    _inviteCodeController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _updateFormDefaults() {
    _authError = null;
    if (_isSignUp) {
      _emailController.clear();
      _passwordController.clear();
    } else {
      if (_isNailTechRole) {
        _emailController.text = 'tech@shobeclaws.ph';
        _passwordController.text = 'admin123';
      } else {
        _emailController.text = 'angela@shobeclaws.ph';
        _passwordController.text = 'password123';
      }
    }
  }

  void _submitAuth() {
    setState(() => _authError = null);
    if (!_formKey.currentState!.validate()) return;

    if (!_isSignUp) {
      if (_isNailTechRole) {
        final tech = widget.store.loginNailTech(
          _emailController.text,
          _passwordController.text,
        );
        if (tech == null) {
          setState(() => _authError = 'Invalid Nail Tech email or password.');
          return;
        }
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => NailTechMainShell(store: widget.store, tech: tech),
          ),
        );
      } else {
        final client = widget.store.loginClient(
          _emailController.text,
          _passwordController.text,
        );
        if (client == null) {
          setState(() => _authError = 'Invalid client email or password.');
          return;
        }
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ClientMainShell(store: widget.store, client: client),
          ),
        );
      }
    } else {
      if (_isNailTechRole) {
        final err = widget.store.registerNailTech(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
          specialty: _specialtyController.text,
          inviteCode: _inviteCodeController.text,
        );
        if (err != null) {
          setState(() => _authError = err);
          return;
        }
        final tech = widget.store.loginNailTech(
          _emailController.text,
          _passwordController.text,
        )!;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => NailTechMainShell(store: widget.store, tech: tech),
          ),
        );
      } else {
        final err = widget.store.registerClient(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
          phone: _phoneController.text,
          preferredShape: _signupShape,
        );
        if (err != null) {
          setState(() => _authError = err);
          return;
        }
        final client = widget.store.loginClient(
          _emailController.text,
          _passwordController.text,
        )!;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ClientMainShell(store: widget.store, client: client),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: buildNailImage('assets/images/splash_nails.jpg'),
          ),
          SafeArea(
            child: Column(
              children: [
                const Expanded(flex: 1, child: SizedBox()),
                Expanded(
                  flex: 6,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: const BoxDecoration(
                      color: ShobeClawsApp.creamBg,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                    ),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: ShobeClawsApp.softYellowCard,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _pillTab(
                                      label: 'Sign In',
                                      active: !_isSignUp,
                                      onTap: () => setState(() {
                                        _isSignUp = false;
                                        _updateFormDefaults();
                                      }),
                                    ),
                                  ),
                                  Expanded(
                                    child: _pillTab(
                                      label: 'Create Account',
                                      active: _isSignUp,
                                      onTap: () => setState(() {
                                        _isSignUp = true;
                                        _updateFormDefaults();
                                      }),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),

                            Row(
                              children: [
                                Expanded(
                                  child: ChoiceChip(
                                    label: const Center(child: Text('💅 Client Account')),
                                    selected: !_isNailTechRole,
                                    selectedColor: ShobeClawsApp.dustyPink,
                                    onSelected: (_) => setState(() {
                                      _isNailTechRole = false;
                                      _updateFormDefaults();
                                    }),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: ChoiceChip(
                                    label: const Center(child: Text('✨ Nail Tech Account')),
                                    selected: _isNailTechRole,
                                    selectedColor: ShobeClawsApp.sageGreen,
                                    labelStyle: TextStyle(
                                      color: _isNailTechRole
                                          ? Colors.white
                                          : ShobeClawsApp.darkOlive,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    onSelected: (_) => setState(() {
                                      _isNailTechRole = true;
                                      _updateFormDefaults();
                                    }),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            Text(
                              _isSignUp
                                  ? (_isNailTechRole
                                      ? 'Register Nail Tech Account'
                                      : 'Create Client Account')
                                  : (_isNailTechRole
                                      ? 'Nail Tech Studio Sign In'
                                      : 'Welcome Back, Gorgeous!'),
                              style: ShobeClawsApp.sectionSerifStyle(size: 20),
                            ),
                            const SizedBox(height: 12),

                            if (_isSignUp) ...[
                              TextFormField(
                                controller: _nameController,
                                decoration: InputDecoration(
                                  labelText:
                                      _isNailTechRole ? 'Nail Tech Name' : 'Full Name',
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty) ? 'Required field' : null,
                              ),
                              const SizedBox(height: 12),
                              if (!_isNailTechRole) ...[
                                TextFormField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  decoration:
                                      const InputDecoration(labelText: 'Mobile Number'),
                                  validator: (v) => (v == null || v.trim().length < 10)
                                      ? 'Enter valid mobile number'
                                      : null,
                                ),
                                const SizedBox(height: 12),
                                DropdownButtonFormField<String>(
                                  value: _signupShape,
                                  decoration: const InputDecoration(
                                      labelText: 'Favorite Nail Shape'),
                                  items: ['Almond', 'Coffin', 'Square', 'Round', 'Stiletto']
                                      .map((s) =>
                                          DropdownMenuItem(value: s, child: Text(s)))
                                      .toList(),
                                  onChanged: (v) =>
                                      setState(() => _signupShape = v ?? 'Almond'),
                                ),
                              ] else ...[
                                TextFormField(
                                  controller: _specialtyController,
                                  decoration: const InputDecoration(
                                    labelText: 'Nail Specialty (e.g., BIAB, Nail Art)',
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _inviteCodeController,
                                  decoration: const InputDecoration(
                                    labelText: 'Studio Invite Code (Hint: SHOBE2026)',
                                    prefixIcon: Icon(Icons.vpn_key_outlined),
                                  ),
                                  validator: (v) => (v == null || v.trim().isEmpty)
                                      ? 'Studio Invite Code is required'
                                      : null,
                                ),
                              ],
                              const SizedBox(height: 12),
                            ],

                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(labelText: 'Email Address'),
                              validator: (v) => (v == null || !v.contains('@'))
                                  ? 'Enter a valid email'
                                  : null,
                            ),
                            const SizedBox(height: 12),

                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                suffixIcon: IconButton(
                                  icon: Icon(_obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility),
                                  onPressed: () => setState(
                                      () => _obscurePassword = !_obscurePassword),
                                ),
                              ),
                              validator: (v) => (v == null || v.length < 6)
                                  ? 'Password must be at least 6 characters'
                                  : null,
                            ),

                            if (_authError != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  _authError!,
                                  style: const TextStyle(
                                      color: Colors.red, fontWeight: FontWeight.w600),
                                ),
                              ),

                            const SizedBox(height: 18),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isNailTechRole
                                    ? ShobeClawsApp.darkOlive
                                    : ShobeClawsApp.dustyPink,
                                foregroundColor: _isNailTechRole
                                    ? Colors.white
                                    : ShobeClawsApp.darkOlive,
                              ),
                              onPressed: _submitAuth,
                              child: Text(
                                _isSignUp
                                    ? (_isNailTechRole
                                        ? 'Create Nail Tech Account'
                                        : 'Create Client Account')
                                    : (_isNailTechRole
                                        ? 'Sign In as Nail Tech'
                                        : 'Sign In as Client'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillTab({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? ShobeClawsApp.sageGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: active ? Colors.white : ShobeClawsApp.darkOlive,
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// PART A: CLIENT APPLICATION SHELL (Zero Nail Tech Access!)
// ============================================================================

class ClientMainShell extends StatefulWidget {
  final StudioDataStore store;
  final ClientAccount client;

  const ClientMainShell({
    super.key,
    required this.store,
    required this.client,
  });

  @override
  State<ClientMainShell> createState() => _ClientMainShellState();
}

class _ClientMainShellState extends State<ClientMainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final clientAppointments = widget.store.appointments
        .where((a) => a.clientEmail.toLowerCase() == widget.client.email.toLowerCase())
        .toList();

    final clientNotifications = widget.store.notifications
        .where((n) => n.recipientEmail.toLowerCase() == widget.client.email.toLowerCase())
        .toList();

    final pages = [
      ClientHomeScreen(
        store: widget.store,
        client: widget.client,
        myAppointments: clientAppointments,
        myNotifications: clientNotifications,
        onNavigateTab: (idx) => setState(() => _currentIndex = idx),
      ),
      ClientScheduleScreen(
        store: widget.store,
        appointments: clientAppointments,
        onBookNew: () => setState(() => _currentIndex = 2),
      ),
      ClientServicesScreen(
        store: widget.store,
        client: widget.client,
      ),
      ClientProfileScreen(
        store: widget.store,
        client: widget.client,
        totalBookings: clientAppointments.length,
      ),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: Colors.white,
        indicatorColor: ShobeClawsApp.sageGreen.withOpacity(0.25),
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: ShobeClawsApp.darkOlive),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today, color: ShobeClawsApp.darkOlive),
            label: 'My Schedule',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            selectedIcon: Icon(Icons.spa, color: ShobeClawsApp.darkOlive),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: ShobeClawsApp.darkOlive),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// CLIENT SCREEN 1: HOME
// ============================================================================

class ClientHomeScreen extends StatelessWidget {
  final StudioDataStore store;
  final ClientAccount client;
  final List<Appointment> myAppointments;
  final List<AppNotification> myNotifications;
  final ValueChanged<int> onNavigateTab;

  const ClientHomeScreen({
    super.key,
    required this.store,
    required this.client,
    required this.myAppointments,
    required this.myNotifications,
    required this.onNavigateTab,
  });

  void _openNotifications(BuildContext context) {
    for (final n in myNotifications) {
      n.isRead = true;
    }
    showModalBottomSheet(
      context: context,
      backgroundColor: ShobeClawsApp.creamBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Notifications & Reminders',
                style: ShobeClawsApp.sectionSerifStyle(size: 18)),
            const SizedBox(height: 12),
            Expanded(
              child: myNotifications.isEmpty
                  ? const Center(child: Text('No notifications yet.'))
                  : ListView.separated(
                      itemCount: myNotifications.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, idx) {
                        final notif = myNotifications[idx];
                        return Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: notif.isReminder
                                ? ShobeClawsApp.softYellowCard
                                : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: ShobeClawsApp.sageGreen.withOpacity(0.35)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(notif.title,
                                        style: const TextStyle(fontWeight: FontWeight.bold)),
                                  ),
                                  Text(notif.timestamp,
                                      style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(notif.body, style: const TextStyle(fontSize: 13)),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = myNotifications.where((n) => !n.isRead).length;
    final todayConfirmed = myAppointments
        .where((a) => a.status == 'Confirmed' && a.date == '2026-11-28')
        .toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Shobe.claws', style: ShobeClawsApp.brandTitleStyle(size: 30)),
                    const Text(
                      'NAILS  •  GEL  •  NAIL ART  •  BIAB',
                      style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: Colors.grey),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined,
                          color: ShobeClawsApp.darkOlive, size: 28),
                      onPressed: () => _openNotifications(context),
                    ),
                    if (unreadCount > 0)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.redAccent,
                          child: Text('$unreadCount',
                              style: const TextStyle(color: Colors.white, fontSize: 10)),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (todayConfirmed.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: ShobeClawsApp.sageGreen,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.alarm_on, color: Colors.white),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Appointment Today: ${todayConfirmed.first.serviceName} at ${todayConfirmed.first.time}!',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: ShobeClawsApp.softYellowCard,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Good day,', style: TextStyle(fontSize: 14)),
                        Text(
                          '${client.name.split(' ').first}!',
                          style: ShobeClawsApp.brandTitleStyle(size: 28),
                        ),
                        const SizedBox(height: 4),
                        const Text('Pretty nails. Happier you.',
                            style: TextStyle(
                                fontFamily: 'Georgia',
                                fontStyle: FontStyle.italic,
                                fontSize: 13,
                                color: Colors.black54)),
                      ],
                    ),
                  ),
                  ClipOval(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        buildNailImage('assets/images/splash_nails.jpg', width: 80, height: 80),
                        Container(width: 80, height: 80, color: Colors.black.withOpacity(0.35)),
                        const Text(
                          'TREAT\nYOUR\nNails',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Georgia',
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: () => onNavigateTab(2),
              icon: const Icon(Icons.calendar_month),
              label: const Text('Book an Appointment'),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Signature Nail Services',
                    style: ShobeClawsApp.sectionSerifStyle(size: 17)),
                TextButton(
                  onPressed: () => onNavigateTab(2),
                  child: const Text('See All'),
                ),
              ],
            ),
            SizedBox(
              height: 142,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: store.services.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, idx) {
                  final service = store.services[idx];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ClientServiceDetailsScreen(
                            store: store,
                            client: client,
                            service: service,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: 122,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ShobeClawsApp.sageGreen.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: buildNailImage(service.imagePath,
                                width: double.infinity, height: 74),
                          ),
                          const SizedBox(height: 6),
                          Text(service.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontFamily: 'Georgia',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12)),
                          Text(service.longevityBadge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 10,
                                  color: ShobeClawsApp.darkOlive,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ShobeClawsApp.dustyPink.withOpacity(0.28),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: ShobeClawsApp.dustyPink),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome,
                          color: ShobeClawsApp.darkOlive, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Nail Aftercare & Longevity Tips',
                        style: ShobeClawsApp.sectionSerifStyle(size: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '💧 Avoid prolonged soaking in hot water during the first 24 hours so gel cures completely.\n'
                    '🌿 Apply cuticle oil daily to prevent lifting and keep nails hydrated.\n'
                    '🧤 Wear gloves when washing dishes or using harsh cleaning chemicals.\n'
                    '✨ Never peel off gel polish—book a gentle Soak-Off Removal every 3–4 weeks!',
                    style: TextStyle(fontSize: 12, height: 1.45),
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

// ============================================================================
// CLIENT SCREEN 2: SERVICES CATALOG
// ============================================================================

class ClientServicesScreen extends StatefulWidget {
  final StudioDataStore store;
  final ClientAccount client;

  const ClientServicesScreen({
    super.key,
    required this.store,
    required this.client,
  });

  @override
  State<ClientServicesScreen> createState() => _ClientServicesScreenState();
}

class _ClientServicesScreenState extends State<ClientServicesScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.store.services.where((s) {
      final matchesText = s.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCat = _selectedCategory == 'All' || s.category == _selectedCategory;
      return matchesText && matchesCat;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Nail Services & Pricing')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: const InputDecoration(
                hintText: 'Search BIAB, Gel Extension, Nail Art...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: ['All', 'BIAB', 'Gel', 'Extensions', 'Art'].map((cat) {
                  final selected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: selected,
                      selectedColor: ShobeClawsApp.sageGreen,
                      labelStyle: TextStyle(
                          color: selected ? Colors.white : ShobeClawsApp.darkOlive,
                          fontWeight: FontWeight.w600),
                      onSelected: (_) => setState(() => _selectedCategory = cat),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, idx) {
                  final service = filtered[idx];
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ClientServiceDetailsScreen(
                            store: widget.store,
                            client: widget.client,
                            service: service,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: ShobeClawsApp.softYellowCard,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: buildNailImage(service.imagePath, width: 78, height: 78),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: ShobeClawsApp.sageGreen,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    service.longevityBadge,
                                    style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(service.name,
                                    style: const TextStyle(
                                        fontFamily: 'Georgia',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16)),
                                Text('${service.duration} • ₱${service.basePrice.toInt()}',
                                    style: const TextStyle(fontSize: 13)),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CLIENT SCREEN 3: SERVICE DETAILS
// ============================================================================

class ClientServiceDetailsScreen extends StatefulWidget {
  final StudioDataStore store;
  final ClientAccount client;
  final NailService service;

  const ClientServiceDetailsScreen({
    super.key,
    required this.store,
    required this.client,
    required this.service,
  });

  @override
  State<ClientServiceDetailsScreen> createState() =>
      _ClientServiceDetailsScreenState();
}

class _ClientServiceDetailsScreenState extends State<ClientServiceDetailsScreen> {
  late String _selectedShape;
  String _selectedLength = 'Short';
  bool _addRemoval = false;
  bool _addNailArt = false;
  bool _addFrenchTip = false;

  @override
  void initState() {
    super.initState();
    _selectedShape = widget.client.preferredShape;
  }

  double get _totalPrice {
    double total = widget.service.basePrice;
    if (_selectedLength == 'Medium (+₱100)') total += 100;
    if (_selectedLength == 'Long (+₱200)') total += 200;
    if (_addRemoval) total += 150;
    if (_addNailArt) total += 200;
    if (_addFrenchTip) total += 100;
    return total;
  }

  List<String> get _selectedAddOns {
    final list = <String>[];
    if (_addRemoval) list.add('Soak-Off Removal (+₱150)');
    if (_addNailArt) list.add('Nail Art (+₱200)');
    if (_addFrenchTip) list.add('French Tip (+₱100)');
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.service.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: buildNailImage(widget.service.imagePath,
                  width: double.infinity, height: 175),
            ),
            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.service.name,
                    style: ShobeClawsApp.sectionSerifStyle(size: 22)),
                Text('₱${widget.service.basePrice.toInt()}',
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: ShobeClawsApp.darkOlive)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '✨ ${widget.service.longevityBadge}  •  ⏱ ${widget.service.duration}',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, color: ShobeClawsApp.darkOlive),
            ),
            const SizedBox(height: 8),
            Text(widget.service.description,
                style: const TextStyle(height: 1.4, color: Colors.black87)),
            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ShobeClawsApp.softYellowCard,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💅 Nail Care & Maintenance Guide:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 6),
                  ...widget.service.aftercareTips.map(
                    (tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text('• $tip', style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            const Text('Preferred Nail Shape',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: ['Almond', 'Coffin', 'Square', 'Round', 'Stiletto'].map((s) {
                final sel = _selectedShape == s;
                return ChoiceChip(
                  label: Text(s),
                  selected: sel,
                  selectedColor: ShobeClawsApp.sageGreen,
                  labelStyle:
                      TextStyle(color: sel ? Colors.white : ShobeClawsApp.darkOlive),
                  onSelected: (_) => setState(() => _selectedShape = s),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),

            const Text('Nail Length Tier',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: ['Short', 'Medium (+₱100)', 'Long (+₱200)'].map((len) {
                final sel = _selectedLength == len;
                return ChoiceChip(
                  label: Text(len),
                  selected: sel,
                  selectedColor: ShobeClawsApp.sageGreen,
                  labelStyle:
                      TextStyle(color: sel ? Colors.white : ShobeClawsApp.darkOlive),
                  onSelected: (_) => setState(() => _selectedLength = len),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),

            const Text('Prep & Add-ons',
                style: TextStyle(fontWeight: FontWeight.bold)),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: ShobeClawsApp.sageGreen,
              title: const Text('Soak-Off / Old Gel Removal (+₱150)'),
              value: _addRemoval,
              onChanged: (v) => setState(() => _addRemoval = v ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: ShobeClawsApp.sageGreen,
              title: const Text('Custom Nail Art (+₱200)'),
              value: _addNailArt,
              onChanged: (v) => setState(() => _addNailArt = v ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: ShobeClawsApp.sageGreen,
              title: const Text('Classic French Tip (+₱100)'),
              value: _addFrenchTip,
              onChanged: (v) => setState(() => _addFrenchTip = v ?? false),
            ),
            const SizedBox(height: 14),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ClientAppointmentFormScreen(
                      store: widget.store,
                      client: widget.client,
                      serviceName: widget.service.name,
                      nailShape: _selectedShape,
                      nailLength: _selectedLength,
                      selectedAddOns: _selectedAddOns,
                      totalPrice: _totalPrice,
                    ),
                  ),
                );
              },
              child: Text('Choose Nail Tech Available Date • ₱${_totalPrice.toInt()}'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CLIENT SCREEN 4: APPOINTMENT FORM
// ============================================================================

class ClientAppointmentFormScreen extends StatefulWidget {
  final StudioDataStore store;
  final ClientAccount client;
  final String serviceName;
  final String nailShape;
  final String nailLength;
  final List<String> selectedAddOns;
  final double totalPrice;

  const ClientAppointmentFormScreen({
    super.key,
    required this.store,
    required this.client,
    required this.serviceName,
    required this.nailShape,
    required this.nailLength,
    required this.selectedAddOns,
    required this.totalPrice,
  });

  @override
  State<ClientAppointmentFormScreen> createState() =>
      _ClientAppointmentFormScreenState();
}

class _ClientAppointmentFormScreenState extends State<ClientAppointmentFormScreen> {
  final _notesController = TextEditingController();
  String? _selectedDate;
  String? _selectedSlot;
  bool _agreedPolicy = false;
  String? _errorMsg;

  @override
  void initState() {
    super.initState();
    for (final entry in widget.store.techCalendarSlots.entries) {
      if (entry.value.isNotEmpty) {
        _selectedDate = entry.key;
        break;
      }
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _submitBooking() {
    if (_selectedDate == null || _selectedSlot == null) {
      setState(() => _errorMsg = 'Please select an available date and time slot.');
      return;
    }
    if (!_agreedPolicy) {
      setState(() => _errorMsg =
          'Please confirm the ₱200 downpayment and cancellation fee policy.');
      return;
    }

    final apt = Appointment(
      id: 'APT-${DateTime.now().millisecondsSinceEpoch.toString().substring(9)}',
      clientEmail: widget.client.email,
      clientName: widget.client.name,
      serviceName: widget.serviceName,
      nailShape: widget.nailShape,
      nailLength: widget.nailLength,
      date: _selectedDate!,
      monthKey: StudioDataStore.monthKeyFromIso(_selectedDate!),
      time: _selectedSlot!,
      addOns: widget.selectedAddOns,
      totalPrice: widget.totalPrice,
      downpaymentPaid: 200,
      notes: _notesController.text.trim(),
      status: 'Pending Tech Approval',
    );

    widget.store.addAppointment(apt);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ClientBookingConfirmationScreen(appointment: apt)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final openDates = widget.store.techCalendarSlots.entries
        .where((e) => e.value.isNotEmpty)
        .map((e) => e.key)
        .toList()
      ..sort();

    final slots = _selectedDate != null
        ? (widget.store.techCalendarSlots[_selectedDate!] ?? [])
        : <String>[];

    return Scaffold(
      appBar: AppBar(title: const Text('Select Available Date & Time')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ShobeClawsApp.softYellowCard,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${widget.serviceName} (${widget.nailShape} • ${widget.nailLength})',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    'Total: ₱${widget.totalPrice.toInt()}  |  Required Downpayment: ₱200',
                    style: const TextStyle(fontSize: 13, color: ShobeClawsApp.darkOlive),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            const Text('1. Nail Tech Available Dates',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 4),
            const Text('Only open dates set by Nail Tech are shown below:',
                style: TextStyle(fontSize: 12, color: Colors.black54)),
            const SizedBox(height: 10),

            openDates.isEmpty
                ? const Text('No open dates available right now.',
                    style: TextStyle(color: Colors.red))
                : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: openDates.map((d) {
                      final sel = _selectedDate == d;
                      return ChoiceChip(
                        label: Text(d),
                        selected: sel,
                        selectedColor: ShobeClawsApp.sageGreen,
                        labelStyle: TextStyle(
                            color: sel ? Colors.white : ShobeClawsApp.darkOlive,
                            fontWeight: FontWeight.bold),
                        onSelected: (_) => setState(() {
                          _selectedDate = d;
                          _selectedSlot = null;
                          _errorMsg = null;
                        }),
                      );
                    }).toList(),
                  ),
            const SizedBox(height: 18),

            const Text('2. Available Time Slots',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              children: slots.map((s) {
                final sel = _selectedSlot == s;
                return ChoiceChip(
                  label: Text(s),
                  selected: sel,
                  selectedColor: ShobeClawsApp.sageGreen,
                  labelStyle: TextStyle(
                      color: sel ? Colors.white : ShobeClawsApp.darkOlive,
                      fontWeight: FontWeight.w600),
                  onSelected: (_) => setState(() {
                    _selectedSlot = s;
                    _errorMsg = null;
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),

            const Text('3. Design Inspo / Notes (Optional)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 6),
            TextField(
              controller: _notesController,
              maxLines: 2,
              decoration: const InputDecoration(
                  hintText: 'Preferred color, nail peg, or special request...'),
            ),
            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ShobeClawsApp.dustyPink.withOpacity(0.28),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: ShobeClawsApp.dustyPink),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('📌 Downpayment & Cancellation Fee Policy',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: ShobeClawsApp.darkOlive)),
                  const SizedBox(height: 6),
                  const Text(
                    '• Downpayment Required: Pay ₱200 via GCash (0917-555-8899 / Shobe.claws) to reserve your slot.\n'
                    '• Cancellation Fee: If you cancel after reserving your slot, the ₱200 downpayment is non-refundable and serves as the cancellation fee.',
                    style: TextStyle(fontSize: 12, height: 1.4),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    activeColor: ShobeClawsApp.sageGreen,
                    title: const Text(
                      'I have sent the ₱200 downpayment and agree to the cancellation fee.',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    value: _agreedPolicy,
                    onChanged: (v) => setState(() {
                      _agreedPolicy = v ?? false;
                      _errorMsg = null;
                    }),
                  ),
                ],
              ),
            ),

            if (_errorMsg != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(_errorMsg!,
                    style: const TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)),
              ),
            const SizedBox(height: 18),

            ElevatedButton.icon(
              onPressed: _submitBooking,
              icon: const Icon(Icons.send),
              label: const Text('Submit Appointment Request'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CLIENT SCREEN 5: BOOKING CONFIRMATION
// ============================================================================

class ClientBookingConfirmationScreen extends StatelessWidget {
  final Appointment appointment;
  const ClientBookingConfirmationScreen({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final balance = appointment.totalPrice - appointment.downpaymentPaid;
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Submitted')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline,
                size: 84, color: ShobeClawsApp.sageGreen),
            const SizedBox(height: 14),
            Text('Booking Request Sent!',
                style: ShobeClawsApp.brandTitleStyle(size: 26)),
            const SizedBox(height: 6),
            const Text(
              'Awaiting Nail Tech confirmation. You will receive a notification once approved.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: ShobeClawsApp.softYellowCard,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Text('${appointment.serviceName} (${appointment.nailShape})',
                      style: const TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('📅 ${appointment.date}  •  ⏰ ${appointment.time}'),
                  const Divider(height: 20),
                  Text('Total Service Price: ₱${appointment.totalPrice.toInt()}'),
                  Text('Downpayment Paid: -₱${appointment.downpaymentPaid.toInt()}',
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  Text('Balance at Studio: ₱${balance.toInt()}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CLIENT SCREEN 6: MY SCHEDULE
// ============================================================================

class ClientScheduleScreen extends StatelessWidget {
  final StudioDataStore store;
  final List<Appointment> appointments;
  final VoidCallback onBookNew;

  const ClientScheduleScreen({
    super.key,
    required this.store,
    required this.appointments,
    required this.onBookNew,
  });

  void _showCancelDialog(BuildContext context, Appointment apt) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Appointment?'),
        content: const Text(
          '⚠️ Cancellation Fee Notice: Canceling a reserved slot forfeits your ₱200 downpayment as a cancellation fee. You can still undo or re-book anytime.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Go Back'),
          ),
          TextButton(
            onPressed: () {
              store.cancelAppointment(apt.id);
              Navigator.pop(ctx);
            },
            child: const Text('Cancel Booking', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Schedule')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: appointments.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.event_busy, size: 60, color: Colors.grey),
                    const SizedBox(height: 12),
                    const Text('No appointments scheduled yet.'),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: 200,
                      child: ElevatedButton(
                          onPressed: onBookNew, child: const Text('Book Now')),
                    ),
                  ],
                ),
              )
            : ListView.separated(
                itemCount: appointments.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, idx) {
                  final apt = appointments[idx];
                  final isCanceled = apt.status == 'Canceled';
                  final isConfirmed = apt.status == 'Confirmed';

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: ShobeClawsApp.sageGreen.withOpacity(0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${apt.serviceName} • ${apt.nailShape}',
                                style: const TextStyle(
                                    fontFamily: 'Georgia',
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: isConfirmed
                                    ? Colors.green.withOpacity(0.15)
                                    : (isCanceled
                                        ? Colors.red.withOpacity(0.15)
                                        : Colors.orange.withOpacity(0.18)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                isCanceled ? 'Canceled (₱200 Fee)' : apt.status,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: isConfirmed
                                      ? Colors.green.shade800
                                      : (isCanceled
                                          ? Colors.red.shade800
                                          : Colors.orange.shade900),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('📅 ${apt.date}  •  ⏰ ${apt.time}'),
                        Text('💅 Length: ${apt.nailLength}'),
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total: ₱${apt.totalPrice.toInt()}',
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            if (!isCanceled)
                              TextButton.icon(
                                onPressed: () => _showCancelDialog(context, apt),
                                icon: const Icon(Icons.cancel_outlined,
                                    color: Colors.red, size: 18),
                                label: const Text('Cancel',
                                    style: TextStyle(color: Colors.red)),
                              )
                            else
                              Row(
                                children: [
                                  TextButton(
                                    onPressed: () =>
                                        store.restoreCanceledAppointment(apt.id),
                                    child: const Text('Undo Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: onBookNew,
                                    child: const Text('Re-book'),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

// ============================================================================
// CLIENT SCREEN 7: PROFILE
// ============================================================================

class ClientProfileScreen extends StatefulWidget {
  final StudioDataStore store;
  final ClientAccount client;
  final int totalBookings;

  const ClientProfileScreen({
    super.key,
    required this.store,
    required this.client,
    required this.totalBookings,
  });

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _allergyController;
  late String _shape;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.client.name);
    _phoneController = TextEditingController(text: widget.client.phone);
    _allergyController = TextEditingController(text: widget.client.allergies);
    _shape = widget.client.preferredShape;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _allergyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Client Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 34,
                  backgroundColor: ShobeClawsApp.dustyPink,
                  child: Icon(Icons.person, size: 36, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.client.name,
                          style: ShobeClawsApp.sectionSerifStyle(size: 19)),
                      Text(widget.client.email,
                          style: const TextStyle(fontSize: 12, color: Colors.black54)),
                      Text('Total Bookings: ${widget.totalBookings}',
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: ShobeClawsApp.darkOlive)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ShobeClawsApp.softYellowCard,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('✨ Claw Rewards Card (5th Visit = ₱150 Off)',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(5, (i) {
                      final active = i < widget.client.loyaltyStamps;
                      return CircleAvatar(
                        radius: 18,
                        backgroundColor:
                            active ? ShobeClawsApp.sageGreen : Colors.white,
                        child: Icon(active ? Icons.check : Icons.spa_outlined,
                            color: active ? Colors.white : Colors.grey, size: 18),
                      );
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Mobile Number'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _shape,
              decoration: const InputDecoration(labelText: 'Default Nail Shape'),
              items: ['Almond', 'Coffin', 'Square', 'Round', 'Stiletto']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => setState(() => _shape = v ?? 'Almond'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _allergyController,
              decoration: const InputDecoration(labelText: 'Allergies / Nail Notes'),
            ),
            const SizedBox(height: 18),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  widget.client.name = _nameController.text.trim();
                  widget.client.phone = _phoneController.text.trim();
                  widget.client.preferredShape = _shape;
                  widget.client.allergies = _allergyController.text.trim();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile saved!')),
                );
              },
              child: const Text('Save Changes'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => AuthScreen(store: widget.store)),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PART B: SECURE NAIL TECH STUDIO SHELL (Zero Client View Switcher!)
// ============================================================================

class NailTechMainShell extends StatefulWidget {
  final StudioDataStore store;
  final NailTechAccount tech;

  const NailTechMainShell({
    super.key,
    required this.store,
    required this.tech,
  });

  @override
  State<NailTechMainShell> createState() => _NailTechMainShellState();
}

class _NailTechMainShellState extends State<NailTechMainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      NailTechBookingsScreen(store: widget.store, tech: widget.tech),
      NailTechCalendarScreen(store: widget.store),
      NailTechSalesExpensesScreen(store: widget.store),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: Colors.white,
        indicatorColor: ShobeClawsApp.sageGreen.withOpacity(0.25),
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment, color: ShobeClawsApp.darkOlive),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month, color: ShobeClawsApp.darkOlive),
            label: 'Calendar Slots',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon:
                Icon(Icons.account_balance_wallet, color: ShobeClawsApp.darkOlive),
            label: 'Monthly Profit',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// NAIL TECH SCREEN 1: BOOKINGS APPROVAL & MONTHLY CLIENT SUMMARY
// ============================================================================

class NailTechBookingsScreen extends StatelessWidget {
  final StudioDataStore store;
  final NailTechAccount tech;

  const NailTechBookingsScreen({
    super.key,
    required this.store,
    required this.tech,
  });

  @override
  Widget build(BuildContext context) {
    final pendingCount = store.appointments
        .where((a) => a.status == 'Pending Tech Approval')
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shobe.claws Studio'),
        actions: [
          IconButton(
            tooltip: 'Log Out',
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => AuthScreen(store: store)),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, ${tech.name}',
                style: ShobeClawsApp.brandTitleStyle(size: 22)),
            Text(tech.specialty,
                style: const TextStyle(fontSize: 12, color: Colors.black54)),
            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: ShobeClawsApp.sageGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Nov 2026 Total Clients',
                            style: TextStyle(color: Colors.white70, fontSize: 12)),
                        Text('${store.totalClientsForMonth('Nov 2026')} Clients',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: ShobeClawsApp.softYellowCard,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Pending Approval',
                            style: TextStyle(color: Colors.black54, fontSize: 12)),
                        Text('$pendingCount Request(s)',
                            style: const TextStyle(
                                color: ShobeClawsApp.darkOlive,
                                fontSize: 19,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            Text('Client Appointments Queue',
                style: ShobeClawsApp.sectionSerifStyle(size: 17)),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.separated(
                itemCount: store.appointments.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, idx) {
                  final apt = store.appointments[idx];
                  final isPending = apt.status == 'Pending Tech Approval';

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: ShobeClawsApp.sageGreen.withOpacity(0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(apt.clientName,
                                style: const TextStyle(
                                    fontFamily: 'Georgia',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                            Text(apt.status,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isPending ? Colors.orange.shade800 : Colors.green,
                                )),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text('💅 ${apt.serviceName} (${apt.nailShape} • ${apt.nailLength})'),
                        Text('📅 ${apt.date}  •  ⏰ ${apt.time}'),
                        Text('💰 Total: ₱${apt.totalPrice.toInt()} (₱200 Downpayment Paid)'),
                        if (apt.notes.isNotEmpty)
                          Text('📝 Note: ${apt.notes}',
                              style: const TextStyle(fontSize: 12, color: Colors.black54)),
                        if (isPending) ...[
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    store.updateAppointmentStatus(apt.id, 'Confirmed');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Confirmed ${apt.clientName}\'s appointment!'),
                                      ),
                                    );
                                  },
                                  child: const Text('Confirm'),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(0, 50),
                                    foregroundColor: Colors.red,
                                    side: const BorderSide(color: Colors.red),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14)),
                                  ),
                                  onPressed: () =>
                                      store.updateAppointmentStatus(apt.id, 'Declined'),
                                  child: const Text('Decline'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NAIL TECH SCREEN 2: INTERACTIVE CALENDAR AVAILABILITY MANAGER
// ============================================================================

class NailTechCalendarScreen extends StatefulWidget {
  final StudioDataStore store;
  const NailTechCalendarScreen({super.key, required this.store});

  @override
  State<NailTechCalendarScreen> createState() => _NailTechCalendarScreenState();
}

class _NailTechCalendarScreenState extends State<NailTechCalendarScreen> {
  DateTime _selectedDate = DateTime(2026, 11, 28);

  String get _isoDate =>
      '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    const allSlots = ['10:00 AM', '1:00 PM', '2:00 PM', '4:00 PM', '5:00 PM'];
    final openSlots = widget.store.techCalendarSlots[_isoDate] ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Set Available Dates & Slots')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pick a date on the calendar and toggle which time slots are open. Clients will only see dates with open slots.',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: ShobeClawsApp.sageGreen.withOpacity(0.4)),
              ),
              child: CalendarDatePicker(
                initialDate: _selectedDate,
                firstDate: DateTime(2026, 11, 1),
                lastDate: DateTime(2027, 6, 30),
                onDateChanged: (newDate) => setState(() => _selectedDate = newDate),
              ),
            ),
            const SizedBox(height: 18),

            Text('Open Time Slots for $_isoDate:',
                style: ShobeClawsApp.sectionSerifStyle(size: 16)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: allSlots.map((slot) {
                final isOpen = openSlots.contains(slot);
                return FilterChip(
                  label: Text(slot),
                  selected: isOpen,
                  selectedColor: ShobeClawsApp.sageGreen,
                  labelStyle: TextStyle(
                      color: isOpen ? Colors.white : ShobeClawsApp.darkOlive,
                      fontWeight: FontWeight.w600),
                  onSelected: (_) => widget.store.toggleCalendarSlot(_isoDate, slot),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NAIL TECH SCREEN 3: MANUAL ADD MONTH + EDITABLE WEEKLY PROFIT & CLIENTS
// ============================================================================

class NailTechSalesExpensesScreen extends StatefulWidget {
  final StudioDataStore store;
  const NailTechSalesExpensesScreen({super.key, required this.store});

  @override
  State<NailTechSalesExpensesScreen> createState() =>
      _NailTechSalesExpensesScreenState();
}

class _NailTechSalesExpensesScreenState extends State<NailTechSalesExpensesScreen> {
  String _selectedMonth = 'Nov 2026';

  // Dialog 1: Manually Add a Custom Month (Not Auto-Generated!)
  void _showAddMonthDialog() {
    final monthCtrl = TextEditingController();
    final weeklyCtrl = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add New Month'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Type the month you want to track (e.g., Jan 2027, Feb 2027):',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: monthCtrl,
                decoration: const InputDecoration(
                  labelText: 'Month Name',
                  hintText: 'e.g., Jan 2027',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: weeklyCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Initial Weekly Profit (₱)',
                  hintText: 'e.g., 2000',
                ),
              ),
              if (errorText != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(errorText!,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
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
                final weekly = double.tryParse(weeklyCtrl.text.trim()) ?? 0;
                final err = widget.store.addCustomMonth(monthCtrl.text, weekly);
                if (err != null) {
                  setDialogState(() => errorText = err);
                  return;
                }
                setState(() => _selectedMonth = monthCtrl.text.trim());
                Navigator.pop(ctx);
              },
              child: const Text('Add Month'),
            ),
          ],
        ),
      ),
    );
  }

  // Dialog 2: Edit Weekly Profit & Walk-in Clients for Selected Month
  void _showEditWeeklyProfitDialog(MonthlyFinanceRecord record) {
    final weeklyCtrl =
        TextEditingController(text: record.weeklyProfit.toStringAsFixed(0));
    final walkInCtrl =
        TextEditingController(text: record.manualClientAdjustment.toString());

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit ${record.monthName} Figures'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: weeklyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Weekly Profit (₱)',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: walkInCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Additional Walk-in / DM Clients',
                prefixIcon: Icon(Icons.people_outline),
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
              final newWeekly =
                  double.tryParse(weeklyCtrl.text.trim()) ?? record.weeklyProfit;
              final walkIns = int.tryParse(walkInCtrl.text.trim()) ??
                  record.manualClientAdjustment;
              widget.store.updateMonthWeeklyProfitAndClients(
                monthName: record.monthName,
                newWeeklyProfit: newWeekly,
                walkInClients: walkIns,
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }

  // Dialog 3: Add Free-Text Studio Expense
  void _showAddCustomExpenseDialog() {
    final itemCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    String targetMonth = _selectedMonth;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Studio Expense'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Type any item or bill paid (e.g., Sabon, Electricity, Gel Polish):',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: itemCtrl,
                decoration: const InputDecoration(
                  labelText: 'Expense / Product Bought',
                  hintText: 'e.g., Sabon / Hand Wash or Electricity Bill',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount Spent (₱)',
                  hintText: 'e.g., 100',
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: targetMonth,
                decoration: const InputDecoration(labelText: 'Month'),
                items: widget.store.userCreatedMonths
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) targetMonth = v;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountCtrl.text.trim()) ?? 0;
              if (itemCtrl.text.trim().isNotEmpty && amount > 0) {
                widget.store.addFreeTextExpense(
                  description: itemCtrl.text,
                  amount: amount,
                  monthKey: targetMonth,
                );
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save Expense'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final months = widget.store.userCreatedMonths;
    if (!months.contains(_selectedMonth) && months.isNotEmpty) {
      _selectedMonth = months.first;
    }

    final currentRecord = widget.store.getMonthRecord(_selectedMonth);
    final totalClients = widget.store.totalClientsForMonth(_selectedMonth);
    final grossSales = widget.store.salesForMonth(_selectedMonth);
    final totalExp = widget.store.expensesForMonth(_selectedMonth);
    final netProfit = widget.store.netProfitForMonth(_selectedMonth);

    final filteredExpenses = widget.store.expenses
        .where((e) => e.monthKey.toLowerCase() == _selectedMonth.toLowerCase())
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales, Weekly Profit & Expenses'),
        actions: [
          IconButton(
            tooltip: 'Add Expense',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: _showAddCustomExpenseDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User-Managed Month Selector + "+ Add Month" Button
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: months.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, idx) {
                        final m = months[idx];
                        final selected = m == _selectedMonth;
                        return ChoiceChip(
                          label: Text(m),
                          selected: selected,
                          selectedColor: ShobeClawsApp.sageGreen,
                          labelStyle: TextStyle(
                            color: selected ? Colors.white : ShobeClawsApp.darkOlive,
                            fontWeight: FontWeight.bold,
                          ),
                          onSelected: (_) => setState(() => _selectedMonth = m),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.add, size: 16, color: Colors.white),
                  label: const Text('Add Month',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                  backgroundColor: ShobeClawsApp.darkOlive,
                  onPressed: _showAddMonthDialog,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Monthly Financial Profit & Editable Weekly Profit Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: ShobeClawsApp.softYellowCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: ShobeClawsApp.sageGreen.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('📊 $_selectedMonth Summary',
                          style: ShobeClawsApp.sectionSerifStyle(size: 17)),
                      IconButton(
                        tooltip: 'Edit Weekly Profit & Clients',
                        icon: const Icon(Icons.edit_note,
                            color: ShobeClawsApp.darkOlive),
                        onPressed: () => _showEditWeeklyProfitDialog(currentRecord),
                      ),
                    ],
                  ),
                  const Divider(height: 14),
                  _financeRow(
                    'Total Clients Served ($_selectedMonth)',
                    '$totalClients client(s)',
                    ShobeClawsApp.darkOlive,
                  ),
                  const SizedBox(height: 6),
                  // Editable Weekly Profit Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Weekly Profit (Editable)',
                          style: TextStyle(fontSize: 13)),
                      GestureDetector(
                        onTap: () => _showEditWeeklyProfitDialog(currentRecord),
                        child: Row(
                          children: [
                            Text(
                              '₱${currentRecord.weeklyProfit.toStringAsFixed(0)} / wk',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: ShobeClawsApp.darkOlive,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.edit,
                                size: 14, color: ShobeClawsApp.darkOlive),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _financeRow('App Booking Sales',
                      '+ ₱${grossSales.toStringAsFixed(0)}', Colors.green.shade800),
                  const SizedBox(height: 6),
                  _financeRow('Total Studio Expenses',
                      '- ₱${totalExp.toStringAsFixed(0)}', Colors.red.shade800),
                  const Divider(height: 18),
                  _financeRow(
                    'Monthly Net Profit',
                    '₱${netProfit.toStringAsFixed(0)}',
                    netProfit >= 0 ? Colors.green.shade900 : Colors.red,
                    isBold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // All Months Overview (Clients per Month + Profit)
            Text('Clients & Profit Across Months',
                style: ShobeClawsApp.sectionSerifStyle(size: 16)),
            const SizedBox(height: 8),
            SizedBox(
              height: 92,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: months.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, idx) {
                  final m = months[idx];
                  final p = widget.store.netProfitForMonth(m);
                  final c = widget.store.totalClientsForMonth(m);
                  final w = widget.store.getMonthRecord(m).weeklyProfit;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedMonth = m),
                    child: Container(
                      width: 150,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: m == _selectedMonth
                            ? ShobeClawsApp.sageGreen.withOpacity(0.15)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: ShobeClawsApp.sageGreen.withOpacity(0.45)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(m,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 13)),
                          Text('Clients: $c  •  Wk: ₱${w.toInt()}',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.black54)),
                          const SizedBox(height: 2),
                          Text(
                            'Net: ₱${p.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: p >= 0 ? Colors.green.shade800 : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),

            // Free-Text Expense List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recorded Expenses ($_selectedMonth)',
                    style: ShobeClawsApp.sectionSerifStyle(size: 16)),
                TextButton.icon(
                  onPressed: _showAddCustomExpenseDialog,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Log Expense'),
                ),
              ],
            ),
            const SizedBox(height: 6),

            if (filteredExpenses.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text('No expenses logged for this month yet.',
                    style: TextStyle(color: Colors.grey)),
              )
            else
              ...filteredExpenses.map((exp) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ShobeClawsApp.sageGreen.withOpacity(0.35)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.receipt_long,
                          color: ShobeClawsApp.darkOlive, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(exp.itemDescription,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('${exp.monthKey} • Logged on ${exp.dateLogged}',
                                style: const TextStyle(
                                    fontSize: 11, color: Colors.black54)),
                          ],
                        ),
                      ),
                      Text(
                        '- ₱${exp.amount.toStringAsFixed(0)}',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade800),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline,
                            size: 18, color: Colors.grey),
                        onPressed: () => widget.store.deleteExpense(exp.id),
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

  Widget _financeRow(String label, String value, Color valueColor,
      {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: isBold ? 15 : 13,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        Text(value,
            style: TextStyle(
                fontSize: isBold ? 16 : 14,
                fontWeight: FontWeight.bold,
                color: valueColor)),
      ],
    );
  }
}