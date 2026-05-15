import 'package:flutter/material.dart';

void main() {
  runApp(const SalonKucingApp());
}

class SalonKucingApp extends StatelessWidget {
  const SalonKucingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Paws & Glow Grooming',
      theme: AppTheme.light,
      home: const GroomingShell(),
    );
  }
}

class AppTheme {
  static const primary = Color(0xFFFF9F66);
  static const primaryDeep = Color(0xFF944A18);
  static const secondary = Color(0xFF92400E);
  static const surface = Color(0xFFF9F9F9);
  static const container = Color(0xFFF3F3F4);
  static const outline = Color(0xFFDAC2B6);
  static const charcoal = Color(0xFF1A1A1A);
  static const muted = Color(0xFF54433A);
  static const accent = Color(0xFFFFEDD5);
  static const success = Color(0xFF88A47C);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        primary: primaryDeep,
        secondary: secondary,
        surface: surface,
      ),
      scaffoldBackgroundColor: surface,
      fontFamily: 'Plus Jakarta Sans',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          height: 1.25,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          height: 1.33,
          fontWeight: FontWeight.w600,
          color: charcoal,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          height: 1.3,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          height: 1.4,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: muted,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          height: 1.42,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        labelSmall: TextStyle(
          fontSize: 12,
          height: 1.35,
          fontWeight: FontWeight.w600,
          color: muted,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: charcoal,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
          side: const BorderSide(color: outline),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: container,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: primaryDeep, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryDeep,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryDeep,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: primaryDeep),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: accent,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w600,
            color: states.contains(WidgetState.selected) ? primaryDeep : muted,
          ),
        ),
      ),
    );
  }
}

class GroomingShell extends StatefulWidget {
  const GroomingShell({super.key});

  @override
  State<GroomingShell> createState() => _GroomingShellState();
}

class _GroomingShellState extends State<GroomingShell> {
  int _index = 0;
  int _bookingSequence = 2418;
  String _activeFilter = 'Semua';

  final List<CatProfile> _cats = [
    const CatProfile(
      name: 'Mochi',
      breed: 'British Shorthair',
      detail: '4 tahun, 4.8 kg, mudah cemas saat hair dryer.',
      icon: Icons.pets_rounded,
    ),
    const CatProfile(
      name: 'Cleo',
      breed: 'Domestic Long Hair',
      detail: '2 tahun, 3.9 kg, perlu extra combing di area ekor.',
      icon: Icons.favorite_rounded,
    ),
  ];

  final List<Reservation> _reservations = [
    Reservation(
      id: 'PG-2418',
      catName: 'Mochi',
      service: groomingServices.first,
      date: 'Sabtu, 18 Mei 2026',
      time: '10:00 - 12:00 WIB',
      groomer: 'Rani',
      status: BookingStatus.confirmed,
    ),
  ];

  Reservation? get _activeReservation =>
      _reservations.isEmpty ? null : _reservations.last;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _goToTab(int index) {
    setState(() => _index = index);
  }

  void _setFilter(String filter) {
    setState(() {
      _activeFilter = filter;
      _index = 1;
    });
  }

  Future<void> _openBookingSheet([GroomingService? initialService]) async {
    final reservation = await showModalBottomSheet<ReservationDraft>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookingSheet(
        cats: _cats,
        initialService: initialService ?? groomingServices.first,
      ),
    );

    if (reservation == null) return;

    setState(() {
      _bookingSequence += 1;
      _reservations.add(
        Reservation(
          id: 'PG-$_bookingSequence',
          catName: reservation.catName,
          service: reservation.service,
          date: reservation.date,
          time: reservation.time,
          groomer: reservation.groomer,
          note: reservation.note,
          status: BookingStatus.waiting,
        ),
      );
      _index = 2;
    });
    _showSnack('Booking ${reservation.service.title} berhasil dibuat.');
  }

  Future<void> _openCatDialog() async {
    final cat = await showDialog<CatProfile>(
      context: context,
      builder: (context) => const CatDialog(),
    );

    if (cat == null) return;

    setState(() => _cats.add(cat));
    _showSnack('Data ${cat.name} berhasil ditambahkan.');
  }

  void _advanceBooking() {
    final reservation = _activeReservation;
    if (reservation == null) return;

    setState(() => reservation.status = reservation.status.next);
    _showSnack('Status booking menjadi ${reservation.status.label}.');
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        reservation: _activeReservation,
        onBook: () => _openBookingSheet(),
        onServices: () => _goToTab(1),
        onViewAll: () => _goToTab(1),
        onSelectService: _openBookingSheet,
      ),
      ServicesPage(
        activeFilter: _activeFilter,
        onFilterChanged: _setFilter,
        onSelectService: _openBookingSheet,
      ),
      BookingsPage(
        reservation: _activeReservation,
        onNewBooking: () => _openBookingSheet(),
        onAdvance: _advanceBooking,
      ),
      ProfilePage(cats: _cats, onAddCat: _openCatDialog),
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const BrandMark(),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: () => _showSnack(
              _activeReservation == null
                  ? 'Belum ada notifikasi booking.'
                  : 'Booking ${_activeReservation!.id} berstatus ${_activeReservation!.status.label}.',
            ),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(child: pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goToTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_cut_rounded),
            selectedIcon: Icon(Icons.content_cut_rounded),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.confirmation_number_outlined),
            selectedIcon: Icon(Icons.confirmation_number_rounded),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            selectedIcon: Icon(Icons.pets_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.reservation,
    required this.onBook,
    required this.onServices,
    required this.onViewAll,
    required this.onSelectService,
  });

  final Reservation? reservation;
  final VoidCallback onBook;
  final VoidCallback onServices;
  final VoidCallback onViewAll;
  final ValueChanged<GroomingService> onSelectService;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 840;

    return ResponsivePage(
      children: [
        Wrap(
          spacing: 24,
          runSpacing: 24,
          children: [
            SizedBox(
              width: isWide ? 560 : double.infinity,
              child: HeroPanel(onBook: onBook, onServices: onServices),
            ),
            SizedBox(
              width: isWide ? 360 : double.infinity,
              child: ReservationTicket(reservation: reservation),
            ),
          ],
        ),
        const SizedBox(height: 40),
        SectionHeader(
          title: 'Paket favorit',
          action: 'Lihat semua',
          onAction: onViewAll,
        ),
        const SizedBox(height: 16),
        ServiceGrid(limit: 3, onSelectService: onSelectService),
        const SizedBox(height: 40),
        const SectionHeader(title: 'Langkah reservasi'),
        const SizedBox(height: 16),
        BookingSteps(status: reservation?.status ?? BookingStatus.waiting),
      ],
    );
  }
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({
    super.key,
    required this.activeFilter,
    required this.onFilterChanged,
    required this.onSelectService,
  });

  final String activeFilter;
  final ValueChanged<String> onFilterChanged;
  final ValueChanged<GroomingService> onSelectService;

  @override
  Widget build(BuildContext context) {
    final services = activeFilter == 'Semua'
        ? groomingServices
        : groomingServices
            .where((service) => service.tags.contains(activeFilter))
            .toList();

    return ResponsivePage(
      children: [
        const PageIntro(
          eyebrow: 'Services',
          title: 'Pilih perawatan terbaik',
          body:
              'Semua layanan dirancang untuk menjaga bulu, kulit, kuku, dan kenyamanan kucing selama proses grooming.',
        ),
        const SizedBox(height: 22),
        ServiceFilters(activeFilter: activeFilter, onChanged: onFilterChanged),
        const SizedBox(height: 28),
        ServiceGrid(services: services, onSelectService: onSelectService),
      ],
    );
  }
}

class BookingsPage extends StatelessWidget {
  const BookingsPage({
    super.key,
    required this.reservation,
    required this.onNewBooking,
    required this.onAdvance,
  });

  final Reservation? reservation;
  final VoidCallback onNewBooking;
  final VoidCallback onAdvance;

  @override
  Widget build(BuildContext context) {
    return ResponsivePage(
      children: [
        const PageIntro(
          eyebrow: 'Bookings',
          title: 'Reservasi aktif',
          body:
              'Pantau status booking, jadwal datang, dan estimasi selesai grooming.',
        ),
        const SizedBox(height: 22),
        ReservationTicket(reservation: reservation),
        const SizedBox(height: 24),
        if (reservation == null)
          FilledButton.icon(
            onPressed: onNewBooking,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Buat Booking'),
          )
        else ...[
          BookingTimeline(status: reservation!.status),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed:
                reservation!.status == BookingStatus.done ? null : onAdvance,
            icon: const Icon(Icons.arrow_upward_rounded),
            label: Text(
              reservation!.status == BookingStatus.done
                  ? 'Booking Selesai'
                  : 'Update Status',
            ),
          ),
        ],
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.cats, required this.onAddCat});

  final List<CatProfile> cats;
  final VoidCallback onAddCat;

  @override
  Widget build(BuildContext context) {
    return ResponsivePage(
      children: [
        const PageIntro(
          eyebrow: 'Profile',
          title: 'Data kucing',
          body:
              'Simpan data kucing agar groomer tahu kebutuhan dan catatan khusus sebelum layanan dimulai.',
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 18,
          runSpacing: 18,
          children: [
            for (final cat in cats) CatProfileCard(cat: cat),
          ],
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: onAddCat,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Tambah Data Kucing'),
        ),
      ],
    );
  }
}

class BookingSheet extends StatefulWidget {
  const BookingSheet({
    super.key,
    required this.cats,
    required this.initialService,
  });

  final List<CatProfile> cats;
  final GroomingService initialService;

  @override
  State<BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<BookingSheet> {
  final _noteController = TextEditingController();
  late String _catName = widget.cats.first.name;
  late GroomingService _service = widget.initialService;
  String _date = 'Sabtu, 18 Mei 2026';
  String _time = '10:00 - 12:00 WIB';
  String _groomer = 'Rani';

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Buat Reservasi',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 18),
            DropdownButtonFormField<GroomingService>(
              initialValue: _service,
              decoration: const InputDecoration(labelText: 'Layanan'),
              items: [
                for (final service in groomingServices)
                  DropdownMenuItem(value: service, child: Text(service.title)),
              ],
              onChanged: (value) =>
                  setState(() => _service = value ?? _service),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _catName,
              decoration: const InputDecoration(labelText: 'Kucing'),
              items: [
                for (final cat in widget.cats)
                  DropdownMenuItem(value: cat.name, child: Text(cat.name)),
              ],
              onChanged: (value) =>
                  setState(() => _catName = value ?? _catName),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _date,
              decoration: const InputDecoration(labelText: 'Tanggal'),
              items: const [
                DropdownMenuItem(
                    value: 'Sabtu, 18 Mei 2026',
                    child: Text('Sabtu, 18 Mei 2026')),
                DropdownMenuItem(
                    value: 'Minggu, 19 Mei 2026',
                    child: Text('Minggu, 19 Mei 2026')),
                DropdownMenuItem(
                    value: 'Senin, 20 Mei 2026',
                    child: Text('Senin, 20 Mei 2026')),
              ],
              onChanged: (value) => setState(() => _date = value ?? _date),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _time,
              decoration: const InputDecoration(labelText: 'Jam'),
              items: const [
                DropdownMenuItem(
                    value: '09:00 - 11:00 WIB',
                    child: Text('09:00 - 11:00 WIB')),
                DropdownMenuItem(
                    value: '10:00 - 12:00 WIB',
                    child: Text('10:00 - 12:00 WIB')),
                DropdownMenuItem(
                    value: '13:00 - 15:00 WIB',
                    child: Text('13:00 - 15:00 WIB')),
              ],
              onChanged: (value) => setState(() => _time = value ?? _time),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _groomer,
              decoration: const InputDecoration(labelText: 'Groomer'),
              items: const [
                DropdownMenuItem(value: 'Rani', child: Text('Rani')),
                DropdownMenuItem(value: 'Dimas', child: Text('Dimas')),
                DropdownMenuItem(value: 'Naya', child: Text('Naya')),
              ],
              onChanged: (value) =>
                  setState(() => _groomer = value ?? _groomer),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Catatan khusus'),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).pop(
                  ReservationDraft(
                    catName: _catName,
                    service: _service,
                    date: _date,
                    time: _time,
                    groomer: _groomer,
                    note: _noteController.text.trim(),
                  ),
                );
              },
              icon: const Icon(Icons.check_rounded),
              label: const Text('Konfirmasi Booking'),
            ),
          ],
        ),
      ),
    );
  }
}

class CatDialog extends StatefulWidget {
  const CatDialog({super.key});

  @override
  State<CatDialog> createState() => _CatDialogState();
}

class _CatDialogState extends State<CatDialog> {
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _detailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      title: const Text('Tambah Data Kucing'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nama kucing'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _breedController,
              decoration: const InputDecoration(labelText: 'Ras'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _detailController,
              decoration: const InputDecoration(labelText: 'Detail'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            final name = _nameController.text.trim();
            final breed = _breedController.text.trim();
            final detail = _detailController.text.trim();
            if (name.isEmpty || breed.isEmpty || detail.isEmpty) return;

            Navigator.of(context).pop(
              CatProfile(
                name: name,
                breed: breed,
                detail: detail,
                icon: Icons.pets_rounded,
              ),
            );
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}

class ReservationTicket extends StatelessWidget {
  const ReservationTicket({super.key, required this.reservation});

  final Reservation? reservation;

  @override
  Widget build(BuildContext context) {
    final item = reservation;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppTheme.outline),
        boxShadow: const [
          BoxShadow(
            color: Color(0x145C3D2E),
            blurRadius: 30,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: item == null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PillLabel(
                    icon: Icons.info_rounded, label: 'Belum ada booking'),
                const SizedBox(height: 18),
                Text('Tiket reservasi akan muncul di sini.',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text('Pilih paket grooming untuk membuat booking baru.',
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PillLabel(
                        icon: Icons.verified_rounded, label: item.status.label),
                    Text(
                      '#${item.id}',
                      style: const TextStyle(
                        color: AppTheme.primaryDeep,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(item.catName,
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(item.service.title,
                    style: Theme.of(context).textTheme.bodyMedium),
                if (item.note.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  SmallTag(label: item.note),
                ],
                const SizedBox(height: 20),
                const Divider(color: AppTheme.outline),
                const SizedBox(height: 20),
                TicketRow(icon: Icons.calendar_today_rounded, label: item.date),
                const SizedBox(height: 12),
                TicketRow(icon: Icons.schedule_rounded, label: item.time),
                const SizedBox(height: 12),
                TicketRow(
                    icon: Icons.person_rounded,
                    label: 'Groomer: ${item.groomer}'),
                const SizedBox(height: 22),
                Container(
                  height: 84,
                  decoration: BoxDecoration(
                    color: AppTheme.container,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Center(
                    child: Icon(Icons.qr_code_2_rounded,
                        size: 56, color: AppTheme.secondary),
                  ),
                ),
              ],
            ),
    );
  }
}

class BookingTimeline extends StatelessWidget {
  const BookingTimeline({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            for (var i = 0; i < BookingStatus.values.length; i++) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    i <= status.index
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    color:
                        i <= status.index ? AppTheme.success : AppTheme.outline,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(BookingStatus.values[i].label,
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(BookingStatus.values[i].description,
                            style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
              if (i != BookingStatus.values.length - 1)
                const Padding(
                  padding: EdgeInsets.only(left: 11, top: 8, bottom: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      height: 24,
                      child: VerticalDivider(
                          color: AppTheme.outline, thickness: 1.5),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class ServiceFilters extends StatelessWidget {
  const ServiceFilters({
    super.key,
    required this.activeFilter,
    required this.onChanged,
  });

  final String activeFilter;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const filters = [
      'Semua',
      'Basic',
      'Medis',
      'Express',
      'Bulu panjang',
      'Senior',
      'Kitten'
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final item in filters)
          FilterChip(
            label: Text(item),
            selected: activeFilter == item,
            onSelected: (_) => onChanged(item),
            selectedColor: AppTheme.primary,
            backgroundColor: AppTheme.container,
            checkmarkColor: Colors.white,
            labelStyle: TextStyle(
              color: activeFilter == item ? Colors.white : AppTheme.muted,
              fontWeight: FontWeight.w700,
            ),
            shape:
                const StadiumBorder(side: BorderSide(color: AppTheme.outline)),
          ),
      ],
    );
  }
}

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({
    super.key,
    this.limit,
    this.services,
    required this.onSelectService,
  });

  final int? limit;
  final List<GroomingService>? services;
  final ValueChanged<GroomingService> onSelectService;

  @override
  Widget build(BuildContext context) {
    final source = services ?? groomingServices;
    final visibleServices =
        limit == null ? source : source.take(limit!).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 980
            ? 3
            : constraints.maxWidth >= 640
                ? 2
                : 1;
        final itemWidth = (constraints.maxWidth - (columns - 1) * 18) / columns;

        return Wrap(
          spacing: 18,
          runSpacing: 18,
          children: [
            for (final service in visibleServices)
              SizedBox(
                width: itemWidth,
                child: ServiceCard(
                  service: service,
                  onSelect: () => onSelectService(service),
                ),
              ),
          ],
        );
      },
    );
  }
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.service, required this.onSelect});

  final GroomingService service;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onSelect,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SoftIcon(icon: service.icon),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(service.title,
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(service.duration,
                            style: Theme.of(context).textTheme.labelSmall),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(service.description,
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tag in service.tags) SmallTag(label: tag)
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      service.price,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppTheme.primaryDeep,
                          ),
                    ),
                  ),
                  IconButton.filled(
                    tooltip: 'Pesan ${service.title}',
                    onPressed: onSelect,
                    icon: const Icon(Icons.arrow_forward_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeroPanel extends StatelessWidget {
  const HeroPanel({super.key, required this.onBook, required this.onServices});

  final VoidCallback onBook;
  final VoidCallback onServices;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.accent,
        borderRadius: BorderRadius.circular(48),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PillLabel(icon: Icons.spa_rounded, label: 'Premium cat spa'),
          const SizedBox(height: 24),
          Text(
            'Reservasi grooming yang tenang untuk kucing kesayangan.',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 12),
          Text(
            'Pilih paket, jadwal, dan catatan perawatan dalam satu alur yang bersih, hangat, dan mudah dipahami.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: 180,
                child: FilledButton.icon(
                  onPressed: onBook,
                  icon: const Icon(Icons.calendar_month_rounded),
                  label: const Text('Booking'),
                ),
              ),
              SizedBox(
                width: 180,
                child: OutlinedButton.icon(
                  onPressed: onServices,
                  icon: const Icon(Icons.content_cut_rounded),
                  label: const Text('Layanan'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BookingSteps extends StatelessWidget {
  const BookingSteps({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final steps = [
      ('Pilih paket', Icons.spa_rounded, status.index >= 0),
      ('Atur jadwal', Icons.calendar_month_rounded, status.index >= 1),
      ('Isi data', Icons.pets_rounded, status.index >= 1),
      ('Datang spa', Icons.check_circle_rounded, status.index >= 3),
    ];

    return Card(
      color: AppTheme.container,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (final step in steps)
              SizedBox(
                width: 180,
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor:
                          step.$3 ? AppTheme.primaryDeep : Colors.white,
                      foregroundColor:
                          step.$3 ? Colors.white : AppTheme.secondary,
                      child: Icon(step.$2, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Text(step.$1,
                            style: Theme.of(context).textTheme.labelLarge)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
              color: AppTheme.accent, shape: BoxShape.circle),
          child: const Icon(Icons.pets_rounded, color: AppTheme.primaryDeep),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Paws & Glow', style: Theme.of(context).textTheme.titleMedium),
            Text('Cat Grooming', style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ],
    );
  }
}

class ResponsivePage extends StatelessWidget {
  const ResponsivePage({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth >= 900 ? 40.0 : 20.0;

        return SingleChildScrollView(
          padding:
              EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children),
            ),
          ),
        );
      },
    );
  }
}

class PageIntro extends StatelessWidget {
  const PageIntro({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.body,
  });

  final String eyebrow;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PillLabel(icon: Icons.auto_awesome_rounded, label: eyebrow),
        const SizedBox(height: 16),
        Text(title, style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 8),
        Text(body, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(
      {super.key, required this.title, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}

class TicketRow extends StatelessWidget {
  const TicketRow({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.secondary),
        const SizedBox(width: 10),
        Expanded(
            child: Text(label, style: Theme.of(context).textTheme.labelLarge)),
      ],
    );
  }
}

class CatProfileCard extends StatelessWidget {
  const CatProfileCard({super.key, required this.cat});

  final CatProfile cat;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 340,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SoftIcon(icon: cat.icon),
              const SizedBox(height: 16),
              Text(cat.name, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(cat.breed, style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 12),
              Text(cat.detail, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}

class PillLabel extends StatelessWidget {
  const PillLabel({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration:
          const ShapeDecoration(color: AppTheme.accent, shape: StadiumBorder()),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppTheme.primaryDeep),
          const SizedBox(width: 8),
          Text(label, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

class SoftIcon extends StatelessWidget {
  const SoftIcon({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration:
          const BoxDecoration(color: AppTheme.accent, shape: BoxShape.circle),
      child: Icon(icon, color: AppTheme.primaryDeep),
    );
  }
}

class SmallTag extends StatelessWidget {
  const SmallTag({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: const ShapeDecoration(
          color: AppTheme.container, shape: StadiumBorder()),
      child: Text(label, style: Theme.of(context).textTheme.labelSmall),
    );
  }
}

class GroomingService {
  const GroomingService({
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.icon,
    required this.tags,
  });

  final String title;
  final String description;
  final String price;
  final String duration;
  final IconData icon;
  final List<String> tags;
}

class CatProfile {
  const CatProfile({
    required this.name,
    required this.breed,
    required this.detail,
    required this.icon,
  });

  final String name;
  final String breed;
  final String detail;
  final IconData icon;
}

class ReservationDraft {
  const ReservationDraft({
    required this.catName,
    required this.service,
    required this.date,
    required this.time,
    required this.groomer,
    required this.note,
  });

  final String catName;
  final GroomingService service;
  final String date;
  final String time;
  final String groomer;
  final String note;
}

class Reservation {
  Reservation({
    required this.id,
    required this.catName,
    required this.service,
    required this.date,
    required this.time,
    required this.groomer,
    required this.status,
    this.note = '',
  });

  final String id;
  final String catName;
  final GroomingService service;
  final String date;
  final String time;
  final String groomer;
  final String note;
  BookingStatus status;
}

enum BookingStatus {
  waiting('Menunggu konfirmasi', 'Admin sudah menerima permintaan reservasi.'),
  confirmed('Dikonfirmasi', 'Slot jadwal tersedia dan booking sudah dikunci.'),
  inProgress('Diproses', 'Grooming sedang dikerjakan oleh groomer.'),
  done('Selesai', 'Reservasi selesai dan siap dicatat pembayarannya.');

  const BookingStatus(this.label, this.description);

  final String label;
  final String description;

  BookingStatus get next {
    if (this == BookingStatus.done) return this;
    return BookingStatus.values[index + 1];
  }
}

const groomingServices = [
  GroomingService(
    title: 'Full Grooming Spa',
    description:
        'Mandi, blow dry, potong kuku, bersihkan telinga, dan sisir bulu menyeluruh.',
    price: 'Rp150K',
    duration: '90-120 menit',
    icon: Icons.spa_rounded,
    tags: ['Basic', 'Bulu sehat', 'Favorit'],
  ),
  GroomingService(
    title: 'Anti Kutu Medis',
    description:
        'Perawatan khusus untuk membantu mengurangi kutu dengan produk ramah kucing.',
    price: 'Rp185K',
    duration: '120 menit',
    icon: Icons.health_and_safety_rounded,
    tags: ['Medis', 'Treatment', 'Aman'],
  ),
  GroomingService(
    title: 'Nail & Ear Care',
    description:
        'Perawatan cepat untuk kuku, telinga, dan area sensitif tanpa sesi mandi penuh.',
    price: 'Rp75K',
    duration: '35 menit',
    icon: Icons.healing_rounded,
    tags: ['Express', 'Ringan'],
  ),
  GroomingService(
    title: 'Long Hair Detangle',
    description:
        'Sisir mendalam untuk bulu panjang dan kusut dengan pendekatan lembut bertahap.',
    price: 'Rp135K',
    duration: '75 menit',
    icon: Icons.brush_rounded,
    tags: ['Bulu panjang', 'Detangle'],
  ),
  GroomingService(
    title: 'Senior Cat Comfort',
    description:
        'Sesi pendek dengan jeda istirahat untuk kucing senior atau mudah lelah.',
    price: 'Rp120K',
    duration: '60 menit',
    icon: Icons.volunteer_activism_rounded,
    tags: ['Senior', 'Gentle'],
  ),
  GroomingService(
    title: 'Kitten First Groom',
    description:
        'Pengenalan grooming pertama yang pelan, hangat, dan bebas tekanan.',
    price: 'Rp95K',
    duration: '50 menit',
    icon: Icons.favorite_rounded,
    tags: ['Kitten', 'Intro'],
  ),
];
