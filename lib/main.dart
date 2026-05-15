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
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primaryDeep,
      secondary: secondary,
      surface: surface,
      error: const Color(0xFFBA1A1A),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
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
        bodyLarge: TextStyle(
          fontSize: 18,
          height: 1.55,
          fontWeight: FontWeight.w400,
          color: charcoal,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          height: 1.5,
          fontWeight: FontWeight.w400,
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
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
          side: const BorderSide(color: outline),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: container,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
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
          elevation: 0,
          shadowColor: const Color(0x145C3D2E),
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

  final _pages = const [
    HomePage(),
    ServicesPage(),
    BookingsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const BrandMark(),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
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
            color: AppTheme.accent,
            shape: BoxShape.circle,
          ),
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
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            8,
            horizontalPadding,
            28,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
              child: const HeroPanel(),
            ),
            SizedBox(
              width: isWide ? 360 : double.infinity,
              child: const ReservationTicket(),
            ),
          ],
        ),
        const SizedBox(height: 40),
        const SectionHeader(title: 'Paket favorit', action: 'Lihat semua'),
        const SizedBox(height: 16),
        const ServiceGrid(limit: 3),
        const SizedBox(height: 40),
        const SectionHeader(title: 'Langkah reservasi'),
        const SizedBox(height: 16),
        const BookingSteps(),
      ],
    );
  }
}

class HeroPanel extends StatelessWidget {
  const HeroPanel({super.key});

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
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_month_rounded),
                  label: const Text('Booking'),
                ),
              ),
              SizedBox(
                width: 180,
                child: OutlinedButton.icon(
                  onPressed: () {},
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

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsivePage(
      children: [
        PageIntro(
          eyebrow: 'Services',
          title: 'Pilih perawatan terbaik',
          body:
              'Semua layanan dirancang untuk menjaga bulu, kulit, kuku, dan kenyamanan kucing selama proses grooming.',
        ),
        SizedBox(height: 22),
        TemperamentChips(),
        SizedBox(height: 28),
        ServiceGrid(),
      ],
    );
  }
}

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsivePage(
      children: [
        PageIntro(
          eyebrow: 'Bookings',
          title: 'Reservasi aktif',
          body:
              'Pantau status booking, jadwal datang, dan estimasi selesai grooming.',
        ),
        SizedBox(height: 22),
        ReservationTicket(),
        SizedBox(height: 24),
        BookingTimeline(),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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
        const Wrap(
          spacing: 18,
          runSpacing: 18,
          children: [
            CatProfileCard(
              name: 'Mochi',
              breed: 'British Shorthair',
              detail: '4 tahun, 4.8 kg, mudah cemas saat hair dryer.',
              icon: Icons.pets_rounded,
            ),
            CatProfileCard(
              name: 'Cleo',
              breed: 'Domestic Long Hair',
              detail: '2 tahun, 3.9 kg, perlu extra combing di area ekor.',
              icon: Icons.favorite_rounded,
            ),
          ],
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: null,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Tambah Data Kucing'),
        ),
      ],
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
  const SectionHeader({super.key, required this.title, this.action});

  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        if (action != null) TextButton(onPressed: () {}, child: Text(action!)),
      ],
    );
  }
}

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({super.key, this.limit});

  final int? limit;

  @override
  Widget build(BuildContext context) {
    final services = limit == null
        ? groomingServices
        : groomingServices.take(limit!).toList();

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
            for (final service in services)
              SizedBox(
                width: itemWidth,
                child: ServiceCard(service: service),
              ),
          ],
        );
      },
    );
  }
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.service});

  final GroomingService service;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                      Text(
                        service.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        service.duration,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              service.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final tag in service.tags) SmallTag(label: tag)],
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
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_forward_rounded),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ReservationTicket extends StatelessWidget {
  const ReservationTicket({super.key});

  @override
  Widget build(BuildContext context) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PillLabel(icon: Icons.verified_rounded, label: 'Dikonfirmasi'),
              Text(
                '#PG-2418',
                style: TextStyle(
                  color: AppTheme.primaryDeep,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text('Mochi', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Full Grooming Spa',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          const Divider(color: AppTheme.outline),
          const SizedBox(height: 20),
          const TicketRow(
            icon: Icons.calendar_today_rounded,
            label: 'Sabtu, 18 Mei 2026',
          ),
          const SizedBox(height: 12),
          const TicketRow(
            icon: Icons.schedule_rounded,
            label: '10:00 - 12:00 WIB',
          ),
          const SizedBox(height: 12),
          const TicketRow(icon: Icons.person_rounded, label: 'Groomer: Rani'),
          const SizedBox(height: 22),
          Container(
            height: 84,
            decoration: BoxDecoration(
              color: AppTheme.container,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Center(
              child: Icon(
                Icons.qr_code_2_rounded,
                size: 56,
                color: AppTheme.secondary,
              ),
            ),
          ),
        ],
      ),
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
          child: Text(label, style: Theme.of(context).textTheme.labelLarge),
        ),
      ],
    );
  }
}

class BookingSteps extends StatelessWidget {
  const BookingSteps({super.key});

  @override
  Widget build(BuildContext context) {
    const steps = [
      ('Pilih paket', Icons.spa_rounded),
      ('Atur jadwal', Icons.calendar_month_rounded),
      ('Isi data', Icons.pets_rounded),
      ('Datang spa', Icons.check_circle_rounded),
    ];

    return Card(
      color: AppTheme.container,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (var i = 0; i < steps.length; i++)
              SizedBox(
                width: 180,
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor:
                          i == 0 ? AppTheme.primaryDeep : Colors.white,
                      foregroundColor:
                          i == 0 ? Colors.white : AppTheme.secondary,
                      child: Icon(steps[i].$2, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        steps[i].$1,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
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

class BookingTimeline extends StatelessWidget {
  const BookingTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    const events = [
      ('Booking diterima', 'Admin sudah menerima permintaan reservasi.', true),
      ('Jadwal dikonfirmasi', 'Slot Sabtu pukul 10:00 WIB tersedia.', true),
      ('Grooming diproses', 'Status akan diperbarui saat kucing tiba.', false),
      ('Selesai', 'Tiket selesai setelah pembayaran dicatat.', false),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            for (var i = 0; i < events.length; i++) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    events[i].$3
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    color: events[i].$3 ? AppTheme.success : AppTheme.outline,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          events[i].$1,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          events[i].$2,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (i != events.length - 1)
                const Padding(
                  padding: EdgeInsets.only(left: 11, top: 8, bottom: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      height: 24,
                      child: VerticalDivider(
                        color: AppTheme.outline,
                        thickness: 1.5,
                      ),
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

class TemperamentChips extends StatefulWidget {
  const TemperamentChips({super.key});

  @override
  State<TemperamentChips> createState() => _TemperamentChipsState();
}

class _TemperamentChipsState extends State<TemperamentChips> {
  final Set<String> _selected = {'Tenang'};
  final _items = const [
    'Tenang',
    'Aktif',
    'Mudah cemas',
    'Senior',
    'Bulu panjang',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final item in _items)
          FilterChip(
            label: Text(item),
            selected: _selected.contains(item),
            onSelected: (selected) {
              setState(() {
                if (selected) {
                  _selected.add(item);
                } else {
                  _selected.remove(item);
                }
              });
            },
            selectedColor: AppTheme.primary,
            backgroundColor: AppTheme.container,
            checkmarkColor: Colors.white,
            labelStyle: TextStyle(
              color: _selected.contains(item) ? Colors.white : AppTheme.muted,
              fontWeight: FontWeight.w700,
            ),
            shape: const StadiumBorder(
              side: BorderSide(color: AppTheme.outline),
            ),
          ),
      ],
    );
  }
}

class CatProfileCard extends StatelessWidget {
  const CatProfileCard({
    super.key,
    required this.name,
    required this.breed,
    required this.detail,
    required this.icon,
  });

  final String name;
  final String breed;
  final String detail;
  final IconData icon;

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
              SoftIcon(icon: icon),
              const SizedBox(height: 16),
              Text(name, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(breed, style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 12),
              Text(detail, style: Theme.of(context).textTheme.bodyMedium),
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
      decoration: const ShapeDecoration(
        color: AppTheme.accent,
        shape: StadiumBorder(),
      ),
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
      decoration: const BoxDecoration(
        color: AppTheme.accent,
        shape: BoxShape.circle,
      ),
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
        color: AppTheme.container,
        shape: StadiumBorder(),
      ),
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
