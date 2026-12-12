import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const RahulPortfolioApp());

final Map<String, GlobalKey> _sectionKeys = {
  'about': GlobalKey(), 'skills': GlobalKey(), 'projects': GlobalKey(),
  'experience': GlobalKey(), 'contact': GlobalKey(),
};

class RahulPortfolioApp extends StatefulWidget {
  const RahulPortfolioApp({super.key});
  @override
  State<RahulPortfolioApp> createState() => _RahulPortfolioAppState();
}

class _RahulPortfolioAppState extends State<RahulPortfolioApp> {
  ThemeMode mode = ThemeMode.dark;
  void toggleTheme() => setState(() => mode =
      mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF6C8CFF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rahul Sharma | Flutter Developer',
      themeMode: mode,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        textTheme: GoogleFonts.interTextTheme(),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF0B1020),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: PortfolioHome(isDark: mode == ThemeMode.dark, onToggleTheme: toggleTheme),
    );
  }
}

class PortfolioHome extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  const PortfolioHome({super.key, required this.isDark, required this.onToggleTheme});

  static const name = 'Rahul Sharma';
  static const email = 'sharmar6240@gmail.com';
  static const phone = '+91-7018121603';
  static const linkedin = 'https://linkedin.com/in/rahul-sharma-126483192';
  // Add your public GitHub URL here when ready.
  static const github = '';

  Future<void> openProject(String url) async {
    final uri = Uri.parse(url);
  
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 900;
    final accent = theme.colorScheme.primary;
    return Scaffold(
      body: SelectionArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true, floating: true, elevation: 0,
              backgroundColor: theme.scaffoldBackgroundColor.withOpacity(.94),
              title: Text('RS.', style: TextStyle(fontWeight: FontWeight.w900, color: accent, letterSpacing: -1)),
              actions: [
                if (wide) ...[
                  _NavText('About', () => _scroll(context, 'about')),
                  _NavText('Skills', () => _scroll(context, 'skills')),
                  _NavText('Projects', () => _scroll(context, 'projects')),
                  _NavText('Experience', () => _scroll(context, 'experience')),
                  _NavText('Contact', () => _scroll(context, 'contact')),
                ],
                IconButton(
                  tooltip: 'Toggle theme',
                  onPressed: onToggleTheme,
                  icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
                ),
                const SizedBox(width: 12),
              ],
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1160),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: wide ? 36 : 22),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const SizedBox(height: 68),
                      _HeroSection(onProjects: () => _scroll(context, 'projects'),
                        onContact: () => _scroll(context, 'contact'), onResume: () => open(Uri.base.resolve('assets/assets/resume.pdf').toString())),
                      const SizedBox(height: 100),
                      _Section(key: _sectionKeys['about'], id: 'about', eyebrow: 'A LITTLE ABOUT ME', title: 'Building apps that solve real problems',
                        child: Text(
                          'I’m a Flutter Developer with 4+ years of experience building and scaling Android, iOS, and Flutter Web/PWA applications. I have contributed to 9+ projects, built 7 applications from scratch (including 5 independently), and published 8+ apps across Google Play and the Apple App Store. I enjoy turning complex requirements into reliable, responsive products.',
                          style: theme.textTheme.titleMedium?.copyWith(height: 1.8, color: theme.colorScheme.onSurface.withOpacity(.76)),
                        )),
                      const SizedBox(height: 78),
                      _Section(key: _sectionKeys['skills'], id: 'skills', eyebrow: 'MY TOOLKIT', title: 'Technologies I work with',
                        child: Wrap(spacing: 10, runSpacing: 10, children: const [
                          'Flutter', 'Dart', 'Flutter Web / PWA', 'GetX', 'BLoC', 'Provider',
                          'Clean Architecture', 'MVC / MVP', 'REST APIs', 'Firebase', 'FCM',
                          'MySQL', 'SQLite', 'Google Maps', 'Mapbox', 'GPS & Geofencing',
                          'Stripe', 'Method Channels', 'Tuya SDK', 'Git', 'Play Console', 'App Store Connect'
                        ].map((s) => _SkillChip(label: s)).toList())),
                      const SizedBox(height: 78),
                      _Section(key: _sectionKeys['projects'], id: 'projects', eyebrow: 'SELECTED WORK', title: 'Projects & contributions',
                        subtitle: 'A selection of products I have built or helped take to production.',
                        child: LayoutBuilder(builder: (context, c) {
                          final cols = c.maxWidth > 850 ? 3 : c.maxWidth > 560 ? 2 : 1;
                          final projects = _projects;
                          return GridView.builder(
                            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                            itemCount: projects.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: cols, crossAxisSpacing: 16, mainAxisSpacing: 16,
                              mainAxisExtent: 285,
                            ),
                            itemBuilder: (_, i) => _ProjectCard(project: projects[i]),
                          );
                        })),
                      const SizedBox(height: 78),
                      _Section(key: _sectionKeys['experience'], id: 'experience', eyebrow: 'CAREER JOURNEY', title: 'Work experience',
                        child: Column(children: const [
                          _Experience(company: 'Unitas Pro', role: 'Flutter Developer', period: 'May 2025 — Present',
                            detail: 'Independently developing Flutter applications from the ground up, owning UI, architecture, REST API integration and state management. Built GPS tracking, Stripe workflows and FCM notifications; handle testing and production releases.'),
                          _Experience(company: 'Apptechies', role: 'Flutter Developer', period: 'March 2025 — April 2025',
                            detail: 'Extended the Miko smart-device application with native Android/iOS developers, integrating Wi-Fi/Bluetooth through Method Channels and Tuya SDK, Firebase and Stripe workflows.'),
                          _Experience(company: 'Webgarh Solutions Pvt. Ltd.', role: 'Flutter Developer', period: 'March 2022 — February 2025',
                            detail: 'Developed Android, iOS and Web/PWA applications with API-driven and location-based features, responsive layouts, state management, databases, maps, device connectivity and payment gateways.'),
                        ])),
                      const SizedBox(height: 78),
                      _Section(key: _sectionKeys['contact'], id: 'contact', eyebrow: 'LET’S CONNECT', title: 'Have a role or project in mind?',
                        subtitle: 'I’m open to discussing Flutter development opportunities and interesting products.',
                        child: Wrap(spacing: 12, runSpacing: 12, children: [
                          FilledButton.icon(onPressed: () => open('mailto:$email'), icon: const Icon(Icons.mail_outline), label: const Text('Email me')),
                          OutlinedButton.icon(onPressed: () => open('https://wa.me/917018121603'), icon: const Icon(Icons.chat_bubble_outline), label: const Text('WhatsApp')),
                          OutlinedButton.icon(onPressed: () => open(linkedin), icon: const Icon(Icons.link), label: const Text('LinkedIn')),
                          if (github.isNotEmpty) OutlinedButton.icon(onPressed: () => open(github), icon: const Icon(Icons.code), label: const Text('GitHub')),
                        ])),
                      const SizedBox(height: 80),
                      Divider(color: theme.dividerColor.withOpacity(.35)),
                      Padding(padding: const EdgeInsets.symmetric(vertical: 26), child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text('© ${DateTime.now().year} Rahul Sharma', style: theme.textTheme.bodySmall),
                          Text('Designed & built with Flutter', style: theme.textTheme.bodySmall?.copyWith(color: accent)),
                        ])),
                    ]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _scroll(BuildContext context, String id) {
    final target = _sectionKeys[id]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOut, alignment: 0.08);
    }
  }
}

class _NavText extends StatelessWidget {
  final String label; final VoidCallback onTap;
  const _NavText(this.label, this.onTap);
  @override Widget build(BuildContext context) => TextButton(onPressed: onTap, child: Text(label));
}

class _HeroSection extends StatelessWidget {
  final VoidCallback onProjects, onContact, onResume;
  const _HeroSection({required this.onProjects, required this.onContact, required this.onResume});
  @override Widget build(BuildContext context) {
    final t = Theme.of(context); final accent = t.colorScheme.primary;
    final w = MediaQuery.sizeOf(context).width;
    return LayoutBuilder(builder: (context, c) {
      final compact = c.maxWidth < 700;
      final intro = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: const Color(0xFF39C98A), borderRadius: BorderRadius.circular(8))),
          const SizedBox(width: 9),
          Text('AVAILABLE FOR OPPORTUNITIES', style: t.textTheme.labelSmall?.copyWith(letterSpacing: 1.5, fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 24),
        Text('Hello, I’m Rahul Sharma', style: (compact ? t.textTheme.headlineMedium : t.textTheme.displaySmall)?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -1.8, height: 1.1)),
        const SizedBox(height: 14),
        Text('Flutter Developer crafting cross-platform mobile & web experiences.',
          style: t.textTheme.titleLarge?.copyWith(color: accent, height: 1.4, fontWeight: FontWeight.w600)),
        const SizedBox(height: 18),
        Text('4+ years of experience • 9+ projects • 8+ published apps',
          style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurface.withOpacity(.65))),
        const SizedBox(height: 28),
        Wrap(spacing: 12, runSpacing: 12, children: [
          FilledButton(onPressed: onProjects, child: const Text('Explore projects')),
          OutlinedButton(onPressed: onContact, child: const Text('Contact me')),
          TextButton.icon(onPressed: onResume, icon: const Icon(Icons.download), label: const Text('Download CV')),
        ]),
      ]);
      final avatar = Container(width: compact ? 150 : 230, height: compact ? 150 : 230,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: [accent.withOpacity(.95), const Color(0xFF9B72F2)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: [BoxShadow(color: accent.withOpacity(.22), blurRadius: 55, spreadRadius: 2)],
        ),
        child: Center(child: Text('RS', style: TextStyle(fontSize: compact ? 55 : 82, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -5))),
      );
      return compact ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: avatar), const SizedBox(height: 42), intro,
      ]) : Row(children: [
        Expanded(flex: 3, child: intro), const SizedBox(width: 50), Expanded(child: Center(child: avatar)),
      ]);
    });
  }
}

class _Section extends StatelessWidget {
  final String id, eyebrow, title; final String? subtitle; final Widget child;
  const _Section({super.key, required this.id, required this.eyebrow, required this.title, this.subtitle, required this.child});
  @override Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(eyebrow, style: t.textTheme.labelSmall?.copyWith(color: t.colorScheme.primary, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Text(title, style: t.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -1)),
      if (subtitle != null) ...[const SizedBox(height: 10), Text(subtitle!, style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurface.withOpacity(.65)))],
      const SizedBox(height: 26), child,
    ]);
  }
}

class _SkillChip extends StatelessWidget {
  final String label; const _SkillChip({required this.label});
  @override Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Container(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
      decoration: BoxDecoration(color: t.colorScheme.primary.withOpacity(.08), border: Border.all(color: t.colorScheme.primary.withOpacity(.22)), borderRadius: BorderRadius.circular(30)),
      child: Text(label, style: t.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600)));
  }
}

class _Project {
  final String name, company, description; final List<String> stack; final IconData icon;
  const _Project(this.name, this.company, this.description, this.stack, this.icon);
}
const _projects = [
  _Project('H2T Admin', 'Unitas Pro', 'Admin workflows for drivers, users, vehicles, bookings and vehicle assignment, with real-time driver map tracking and FCM notifications.', ['Flutter', 'MVP', 'Google Maps', 'GPS', 'FCM'], Icons.admin_panel_settings_outlined),
  _Project('H2T Driver', 'Unitas Pro', 'Driver authentication, booking offers and trip management with live/background location tracking.', ['Flutter', 'MVP', 'REST APIs', 'Background GPS'], Icons.local_taxi_outlined),
  _Project('United Corporate Cars', 'Unitas Pro', 'Customer cab-booking app with login, profile, booking status, ride history, Stripe workflows and live GPS.', ['Flutter', 'MVP', 'Stripe', 'GPS'], Icons.directions_car_outlined),
  _Project('BigText Board', 'Unitas Pro', 'Digital passenger pickup signage with configurable text, fonts, colours, backgrounds, subscriptions and ads.', ['Flutter', 'MVP', 'Play Billing', 'IAP', 'Ads'], Icons.signpost_outlined),
  _Project('Dove Blasters', 'Webgarh Solutions', 'Property listings, details, cart and booking workflows with Mapbox, SQLite and Stripe integration.', ['Flutter', 'GetX', 'Mapbox', 'SQLite', 'Stripe'], Icons.home_work_outlined),
  _Project('Medical Labs', 'Webgarh Solutions', 'Medical sample-collector location tracking, sample information and status updates with Firebase Authentication.', ['Flutter', 'Provider', 'Firebase', 'Mapbox'], Icons.medical_services_outlined),
  _Project('GeoFx', 'Webgarh Solutions', 'Responsive event PWA with geofencing to detect configured locations and trigger background audio.', ['Flutter Web', 'PWA', 'Provider', 'Geofencing'], Icons.map_outlined),
  _Project('Shiur Cloud', 'Webgarh Solutions', 'Audio, video and PDF streaming/downloads with AWS storage, Firebase Authentication and offline caching.', ['Flutter', 'Firebase', 'AWS', 'SQLite'], Icons.cloud_outlined),
  _Project('Miko', 'Apptechies', 'Smart-device app enhancements with Wi-Fi/Bluetooth connectivity via native Method Channels and Tuya SDK.', ['Flutter', 'GetX', 'Tuya SDK', 'Method Channels'], Icons.devices_other_outlined),
];

class _ProjectCard extends StatelessWidget {
  final _Project project; const _ProjectCard({required this.project});
  @override Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Container(padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: t.cardColor, borderRadius: BorderRadius.circular(20),
        border: Border.all(color: t.dividerColor.withOpacity(.45))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 48, height: 48, decoration: BoxDecoration(color: t.colorScheme.primary.withOpacity(.12), borderRadius: BorderRadius.circular(14)),
          child: Icon(project.icon, color: t.colorScheme.primary)),
        const Spacer(),
        Text(project.name, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(project.company, style: t.textTheme.labelMedium?.copyWith(color: t.colorScheme.primary)),
        const SizedBox(height: 10),
        Text(project.description, maxLines: 3, overflow: TextOverflow.ellipsis,
          style: t.textTheme.bodySmall?.copyWith(height: 1.45, color: t.colorScheme.onSurface.withOpacity(.72))),
        const SizedBox(height: 13),
        Wrap(spacing: 6, runSpacing: 6, children: project.stack.take(4).map((s) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(color: t.colorScheme.onSurface.withOpacity(.06), borderRadius: BorderRadius.circular(8)),
          child: Text(s, style: t.textTheme.labelSmall),
        )).toList()),
      ]),
    );
  }
}

class _Experience extends StatelessWidget {
  final String company, role, period, detail;
  const _Experience({required this.company, required this.role, required this.period, required this.detail});
  @override Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(padding: const EdgeInsets.only(bottom: 26), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 12, height: 12, margin: const EdgeInsets.only(top: 6), decoration: BoxDecoration(color: t.colorScheme.primary, shape: BoxShape.circle)),
      const SizedBox(width: 18),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(company, style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 3),
        Text('$role  •  $period', style: t.textTheme.labelLarge?.copyWith(color: t.colorScheme.primary)),
        const SizedBox(height: 9),
        Text(detail, style: t.textTheme.bodyMedium?.copyWith(height: 1.6, color: t.colorScheme.onSurface.withOpacity(.72))),
      ])),
    ]));
  }
}
