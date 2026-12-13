import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

part 'projects.dart';
part 'project_detail_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Clean web URLs: /project/h2t-driver instead of /#/project/h2t-driver.
  usePathUrlStrategy();
  // Load the font weights before the first frame so text is measured with the
  // final font (avoids a font swap and cards being sized for the fallback font).
  try {
    await GoogleFonts.pendingFonts([
      for (final w in [FontWeight.w400, FontWeight.w500, FontWeight.w600, FontWeight.w700, FontWeight.w800])
        GoogleFonts.plusJakartaSans(fontWeight: w),
    ]).timeout(const Duration(seconds: 3));
  } catch (_) {
    // Offline or blocked: fall back to the platform font.
  }
  runApp(const RahulPortfolioApp());
}

// ─────────────────────────────────────────────────────────────────────────────
// Profile data
// ─────────────────────────────────────────────────────────────────────────────

class Profile {
  static const name = 'Rahul Sharma';
  static const role = 'Flutter Developer';
  static const currentCompany = 'Unitas Pro';
  static const email = 'sharmar6240@gmail.com';
  static const phone = '+91-7018121603';
  static const whatsapp = 'https://wa.me/917018121603';
  static const linkedin = 'https://linkedin.com/in/rahul-sharma-126483192';
  // Add your public GitHub URL here when ready.
  static const github = '';
  // Drop a square photo at assets/profile.jpg, list it under `assets:` in
  // pubspec.yaml and set this to 'assets/profile.jpg' to replace the initials.
  static const photoAsset = '';
}

class _Stat {
  final String value, label;
  const _Stat(this.value, this.label);
}

const _stats = [
  _Stat('4+', 'Years experience'),
  _Stat('9+', 'Projects'),
  _Stat('7', 'Built from scratch'),
  _Stat('8+', 'Store releases'),
];

// Projects (_Project, _projects) live in projects.dart.

class _Job {
  final String company, role, period, detail;
  final List<String> highlights;
  final bool current;
  const _Job(this.company, this.role, this.period, this.detail, this.highlights, {this.current = false});
}

const _jobs = [
  _Job('Unitas Pro', 'Flutter Developer', 'May 2025 — Present',
      'Independently developing Flutter applications from the ground up, owning UI, architecture, REST API integration and state management. Built GPS tracking, Stripe workflows and FCM notifications; handle testing and production releases.',
      ['GPS tracking', 'Stripe', 'FCM', 'Store releases'], current: true),
  _Job('Apptechies', 'Flutter Developer', 'Mar 2025 — Apr 2025',
      'Extended the Miko smart-device application with native Android/iOS developers, integrating Wi-Fi/Bluetooth through Method Channels and the Tuya SDK, plus Firebase and Stripe workflows.',
      ['Method Channels', 'Tuya SDK', 'Bluetooth / Wi-Fi']),
  _Job('Webgarh Solutions Pvt. Ltd.', 'Flutter Developer', 'Mar 2022 — Feb 2025',
      'Developed Android, iOS and Web/PWA applications with API-driven and location-based features, responsive layouts, state management, databases, maps, device connectivity and payment gateways.',
      ['Flutter Web / PWA', 'Mapbox', 'Firebase', 'Payments']),
];

const _toolkit = [
  'Flutter', 'Dart', 'Flutter Web / PWA', 'GetX', 'BLoC', 'Provider', 'Clean Architecture', 'MVC / MVP',
  'REST APIs', 'Firebase', 'FCM', 'MySQL', 'SQLite', 'Google Maps', 'Mapbox', 'GPS & Geofencing',
  'Stripe', 'PayPal', 'Google Ads', 'Subscriptions', 'In-app purchases', 'Method Channels', 'Tuya SDK', 'Git', 'Play Console', 'App Store Connect',
];

// ─────────────────────────────────────────────────────────────────────────────
// Design tokens
// ─────────────────────────────────────────────────────────────────────────────

class _Palette {
  final Color bg, surface, border, strongBorder, ink, muted, subtle, accent, accentSoft, tile;
  final Color success, successSoft, band, bandField, bandFieldBorder, bandMuted;
  const _Palette({
    required this.bg, required this.surface, required this.border, required this.strongBorder,
    required this.ink, required this.muted, required this.subtle, required this.accent,
    required this.accentSoft, required this.tile, required this.success, required this.successSoft,
    required this.band, required this.bandField, required this.bandFieldBorder, required this.bandMuted,
  });

  static const light = _Palette(
    bg: Color(0xFFF8FAFC), surface: Colors.white, border: Color(0xFFE2E8F0), strongBorder: Color(0xFFCBD5E1),
    ink: Color(0xFF0B1F3A), muted: Color(0xFF475569), subtle: Color(0xFF64748B), accent: Color(0xFF1D4ED8),
    accentSoft: Color(0xFFEFF6FF), tile: Color(0xFFF8FAFC), success: Color(0xFF047857), successSoft: Color(0xFFECFDF5),
    band: Color(0xFF0B1F3A), bandField: Color(0xFF12294A), bandFieldBorder: Color(0xFF334155), bandMuted: Color(0xFFCBD5E1),
  );

  static const dark = _Palette(
    bg: Color(0xFF0A1220), surface: Color(0xFF111B2E), border: Color(0xFF1F2B44), strongBorder: Color(0xFF334155),
    ink: Color(0xFFE2E8F0), muted: Color(0xFF9FB0C7), subtle: Color(0xFF8193AB), accent: Color(0xFF3B82F6),
    accentSoft: Color(0xFF13233F), tile: Color(0xFF0D1626), success: Color(0xFF34D399), successSoft: Color(0xFF0F2A24),
    band: Color(0xFF0F1D36), bandField: Color(0xFF15284A), bandFieldBorder: Color(0xFF334155), bandMuted: Color(0xFFCBD5E1),
  );

  static _Palette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

const double _maxContentWidth = 1200;

// ─────────────────────────────────────────────────────────────────────────────
// App
// ─────────────────────────────────────────────────────────────────────────────

class RahulPortfolioApp extends StatefulWidget {
  const RahulPortfolioApp({super.key});
  @override
  State<RahulPortfolioApp> createState() => _RahulPortfolioAppState();
}

class _RahulPortfolioAppState extends State<RahulPortfolioApp> {
  ThemeMode mode = ThemeMode.light;
  void toggleTheme() => setState(() => mode = mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  ThemeData _theme(Brightness brightness) {
    final p = brightness == Brightness.dark ? _Palette.dark : _Palette.light;
    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: p.bg,
      colorScheme: ColorScheme.fromSeed(seedColor: p.accent, brightness: brightness)
          .copyWith(primary: p.accent, onPrimary: Colors.white, surface: p.surface),
      dividerColor: p.border,
    );
    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(bodyColor: p.ink, displayColor: p.ink),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rahul Sharma | Flutter Developer',
      themeMode: mode,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      onGenerateRoute: _route,
    );
  }

  /// '/' is the portfolio; `/project/<slug>` is a project's detail page.
  Route<void> _route(RouteSettings settings) {
    final segments = Uri.parse(settings.name ?? '/').pathSegments;
    final project = segments.length == 2 && segments.first == 'project' ? _projectBySlug(segments[1]) : null;
    if (project != null) {
      return MaterialPageRoute(settings: settings,
        builder: (_) => _ProjectDetailPage(project: project, onToggleTheme: toggleTheme));
    }
    return MaterialPageRoute(settings: const RouteSettings(name: '/'),
      builder: (_) => PortfolioHome(isDark: mode == ThemeMode.dark, onToggleTheme: toggleTheme));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Page
// ─────────────────────────────────────────────────────────────────────────────

class PortfolioHome extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  const PortfolioHome({super.key, required this.isDark, required this.onToggleTheme});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final _keys = {
    'top': GlobalKey(), 'services': GlobalKey(), 'work': GlobalKey(), 'experience': GlobalKey(), 'contact': GlobalKey(),
  };
  bool _showAllProjects = false;

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _openResume() => _open(Uri.base.resolve('assets/assets/resume.pdf').toString());

  void _scrollTo(String id) {
    final target = _keys[id]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 550), curve: Curves.easeInOut, alignment: 0.02);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 700;
    final sectionGap = compact ? 64.0 : 88.0;
    final projects = _showAllProjects ? _projects : _projects.where((x) => x.featured).toList();

    return Scaffold(
      body: SelectionArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              toolbarHeight: 72,
              titleSpacing: 0,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: p.surface,
              surfaceTintColor: Colors.transparent,
              shape: Border(bottom: BorderSide(color: p.border)),
              title: _Constrained(
                child: _NavBar(
                  isDark: widget.isDark,
                  onToggleTheme: widget.onToggleTheme,
                  onNavigate: _scrollTo,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _Constrained(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  KeyedSubtree(
                    key: _keys['top'],
                    child: _Hero(onWork: () => _scrollTo('work'), onResume: _openResume),
                  ),
                  _CompaniesStrip(onCompany: () => _scrollTo('experience')),
                  SizedBox(height: sectionGap),
                  _Section(
                    key: _keys['services'],
                    eyebrow: 'WHAT I DO',
                    title: 'End-to-end Flutter delivery',
                    child: const _Services(),
                  ),
                  SizedBox(height: sectionGap),
                  _Section(
                    key: _keys['work'],
                    eyebrow: 'CASE STUDIES',
                    title: _showAllProjects ? 'All projects' : 'Recent work',
                    subtitle: 'Products I have built or helped take to production.',
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _ResponsiveGrid(
                        minItemWidth: 320,
                        children: projects.map((x) => _CaseCard(project: x)).toList(),
                      ),
                      const SizedBox(height: 20),
                      TextButton(
                        onPressed: () => setState(() => _showAllProjects = !_showAllProjects),
                        style: TextButton.styleFrom(
                          foregroundColor: p.accent,
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                        ),
                        child: Text(_showAllProjects ? 'Show featured only ↑' : 'See all ${_projects.length} projects →'),
                      ),
                    ]),
                  ),
                  SizedBox(height: sectionGap),
                  _Section(
                    key: _keys['experience'],
                    eyebrow: 'EXPERIENCE',
                    title: 'Where I’ve worked',
                    child: Column(children: [
                      for (final job in _jobs) ...[_JobCard(job: job), const SizedBox(height: 16)],
                    ]),
                  ),
                  SizedBox(height: sectionGap - 16),
                  const _Section(
                    eyebrow: 'HOW I WORK',
                    title: 'From brief to store release',
                    child: _Process(),
                  ),
                  SizedBox(height: sectionGap),
                  _ContactBand(key: _keys['contact'], onOpen: _open),
                  const _Footer(),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Layout helpers
// ─────────────────────────────────────────────────────────────────────────────

class _Constrained extends StatelessWidget {
  final Widget child;
  const _Constrained({required this.child});
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth + 64),
        child: Padding(padding: EdgeInsets.symmetric(horizontal: w < 600 ? 20 : 32), child: child),
      ),
    );
  }
}

/// Lays children out in equal-width columns that wrap as space shrinks.
class _ResponsiveGrid extends StatelessWidget {
  static const double spacing = 20;
  final double minItemWidth;
  final List<Widget> children;
  const _ResponsiveGrid({required this.minItemWidth, required this.children});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = ((c.maxWidth + spacing) / (minItemWidth + spacing)).floor().clamp(1, children.length);
      final rows = <Widget>[];
      for (var i = 0; i < children.length; i += cols) {
        final cells = <Widget>[];
        for (var j = 0; j < cols; j++) {
          if (j > 0) cells.add(SizedBox(width: spacing));
          cells.add(Expanded(child: i + j < children.length ? children[i + j] : const SizedBox()));
        }
        if (rows.isNotEmpty) rows.add(SizedBox(height: spacing));
        // No IntrinsicHeight: on web it under-measures wrapped text and clips the tallest card.
        rows.add(Row(crossAxisAlignment: CrossAxisAlignment.start, children: cells));
      }
      return Column(children: rows);
    });
  }
}

/// White card with a 1px border; optionally lifts on hover.
class _Card extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool hoverable, elevated;
  final VoidCallback? onTap; // Makes the whole card clickable (and keyboard-focusable).
  const _Card({required this.child, this.padding = const EdgeInsets.all(28), this.hoverable = false, this.elevated = false, this.onTap});
  @override
  State<_Card> createState() => _CardState();
}

class _CardState extends State<_Card> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final lifted = widget.hoverable && _hovered;
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0, lifted ? -4 : 0, 0),
      padding: widget.padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: lifted ? p.accent.withValues(alpha: .4) : p.border),
        boxShadow: [
          if (widget.elevated || lifted)
            BoxShadow(color: const Color(0xFF0F172A).withValues(alpha: lifted ? .09 : .06), blurRadius: 30, offset: const Offset(0, 10)),
        ],
      ),
      child: widget.child,
    );
    if (widget.onTap != null) {
      return InkWell(
        onTap: widget.onTap,
        onHover: widget.hoverable ? (h) => setState(() => _hovered = h) : null,
        onFocusChange: widget.hoverable ? (f) => setState(() => _hovered = f) : null,
        borderRadius: BorderRadius.circular(14),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        child: card,
      );
    }
    if (!widget.hoverable) return card;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: card,
    );
  }
}

class _Section extends StatelessWidget {
  final String eyebrow, title;
  final String? subtitle;
  final Widget child;
  const _Section({super.key, required this.eyebrow, required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final compact = MediaQuery.sizeOf(context).width < 700;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(eyebrow, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: .6, color: p.accent)),
      const SizedBox(height: 10),
      Text(title, style: TextStyle(fontSize: compact ? 30 : 38, fontWeight: FontWeight.w800, letterSpacing: -1, height: 1.15, color: p.ink)),
      if (subtitle != null) ...[
        const SizedBox(height: 10),
        Text(subtitle!, style: TextStyle(fontSize: 17, height: 1.5, color: p.muted)),
      ],
      const SizedBox(height: 32),
      child,
    ]);
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _PrimaryButton(this.label, this.onPressed);
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final style = FilledButton.styleFrom(
      backgroundColor: p.accent,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
    );
    return FilledButton(onPressed: onPressed, style: style, child: Text(label));
  }
}

class _SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  const _SecondaryButton(this.label, this.onPressed, {this.icon});
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final style = OutlinedButton.styleFrom(
      backgroundColor: p.surface,
      foregroundColor: p.ink,
      side: BorderSide(color: p.strongBorder),
      padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
    );
    return icon == null
        ? OutlinedButton(onPressed: onPressed, style: style, child: Text(label))
        : OutlinedButton.icon(onPressed: onPressed, style: style, icon: Icon(icon, size: 18), label: Text(label));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Navigation
// ─────────────────────────────────────────────────────────────────────────────

class _NavBar extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  final void Function(String id) onNavigate;
  const _NavBar({required this.isDark, required this.onToggleTheme, required this.onNavigate});

  static const _links = {'Services': 'services', 'Case studies': 'work', 'Experience': 'experience', 'Contact': 'contact'};

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Row(children: [
      InkWell(
        onTap: () => onNavigate('top'),
        borderRadius: BorderRadius.circular(8),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 34, height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: p.accent, borderRadius: BorderRadius.circular(8)),
            child: const Text('RS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
          ),
          const SizedBox(width: 10),
          Text(Profile.name, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: p.ink)),
        ]),
      ),
      const Spacer(),
      if (wide)
        for (final e in _links.entries)
          TextButton(
            onPressed: () => onNavigate(e.value),
            style: TextButton.styleFrom(
              foregroundColor: p.muted,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
            child: Text(e.key),
          ),
      const SizedBox(width: 4),
      IconButton(
        tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
        onPressed: onToggleTheme,
        color: p.muted,
        icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      ),
      if (wide) ...[
        const SizedBox(width: 8),
        FilledButton(
          onPressed: () => onNavigate('contact'),
          style: FilledButton.styleFrom(
            backgroundColor: p.ink,
            foregroundColor: p.surface,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          child: const Text('Book a call'),
        ),
      ] else
        PopupMenuButton<String>(
          tooltip: 'Menu',
          icon: Icon(Icons.menu, color: p.ink),
          onSelected: onNavigate,
          itemBuilder: (_) => [for (final e in _links.entries) PopupMenuItem(value: e.value, child: Text(e.key))],
        ),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Hero
// ─────────────────────────────────────────────────────────────────────────────

class _Hero extends StatelessWidget {
  final VoidCallback onWork, onResume;
  const _Hero({required this.onWork, required this.onResume});

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final headlineSize = width >= 1100 ? 54.0 : width >= 600 ? 44.0 : 34.0;

    final intro = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(color: p.successSoft, borderRadius: BorderRadius.circular(999)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 7, height: 7, decoration: BoxDecoration(color: p.success, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Flexible(
            child: Text('Available for full-time & contract roles',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.success)),
          ),
        ]),
      ),
      const SizedBox(height: 22),
      Text(
        'Flutter developer helping teams launch reliable mobile & web products.',
        style: TextStyle(fontSize: headlineSize, fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -1.6, color: p.ink),
      ),
      const SizedBox(height: 20),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Text(
          '4+ years building Android, iOS and Flutter Web apps — with real-time location, payments, notifications and device connectivity.',
          style: TextStyle(fontSize: width < 600 ? 17 : 19, height: 1.6, color: p.muted),
        ),
      ),
      const SizedBox(height: 32),
      Wrap(spacing: 12, runSpacing: 12, children: [
        _PrimaryButton('View case studies', onWork),
        _SecondaryButton('Download CV', onResume, icon: Icons.download_rounded),
      ]),
    ]);

    return Padding(
      padding: EdgeInsets.only(top: width < 700 ? 48 : 80, bottom: 64),
      child: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth < 900) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            intro,
            const SizedBox(height: 40),
            const _ProfileCard(),
          ]);
        }
        return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(flex: 3, child: intro),
          const SizedBox(width: 48),
          const Expanded(flex: 2, child: _ProfileCard()),
        ]);
      }),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    Widget stat(_Stat s) => Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: p.tile, borderRadius: BorderRadius.circular(10)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s.value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: p.ink)),
            const SizedBox(height: 2),
            Text(s.label, style: TextStyle(fontSize: 13, color: p.muted)),
          ]),
        );

    return _Card(
      elevated: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: p.border,
            backgroundImage: Profile.photoAsset.isEmpty ? null : const AssetImage(Profile.photoAsset),
            child: Profile.photoAsset.isEmpty
                ? Text('RS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: p.accent))
                : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(Profile.name, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19, color: p.ink)),
              const SizedBox(height: 2),
              Text('${Profile.role} · ${Profile.currentCompany}', style: TextStyle(fontSize: 14, color: p.muted)),
            ]),
          ),
        ]),
        const SizedBox(height: 24),
        Row(children: [Expanded(child: stat(_stats[0])), const SizedBox(width: 12), Expanded(child: stat(_stats[1]))]),
        const SizedBox(height: 12),
        Row(children: [Expanded(child: stat(_stats[2])), const SizedBox(width: 12), Expanded(child: stat(_stats[3]))]),
      ]),
    );
  }
}

class _CompaniesStrip extends StatelessWidget {
  /// Tapping a company name scrolls to the Experience section.
  final VoidCallback onCompany;
  const _CompaniesStrip({required this.onCompany});
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final company = TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: p.subtle);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: p.border), bottom: BorderSide(color: p.border))),
      child: Wrap(
        spacing: 32,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text('COMPANIES I’VE WORKED WITH',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 1, color: p.subtle)),
          for (final name in const ['Unitas Pro', 'Apptechies', 'Webgarh Solutions'])
            Tooltip(
              message: 'See my experience at $name',
              child: TextButton(
                onPressed: onCompany,
                style: TextButton.styleFrom(
                  foregroundColor: p.subtle,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                ).copyWith(
                  foregroundColor: WidgetStateProperty.resolveWith(
                      (s) => s.contains(WidgetState.hovered) || s.contains(WidgetState.focused) ? p.accent : p.subtle),
                ),
                child: Text(name, style: company.copyWith(color: null)),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Services
// ─────────────────────────────────────────────────────────────────────────────

class _Services extends StatelessWidget {
  const _Services();
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const _ResponsiveGrid(minItemWidth: 300, children: [
        _ServiceCard(Icons.phone_iphone_outlined, 'Mobile apps',
            'Android & iOS from one codebase, built with Clean Architecture, BLoC, GetX or Provider.'),
        _ServiceCard(Icons.desktop_windows_outlined, 'Flutter Web & PWA',
            'Responsive web apps and installable PWAs, including geofencing and background audio.'),
        _ServiceCard(Icons.hub_outlined, 'Integrations',
            'Maps & GPS, Stripe, FCM, Firebase, REST APIs, native Method Channels and the Tuya SDK.'),
      ]),
      const SizedBox(height: 28),
      Text('TOOLKIT', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 1, color: p.subtle)),
      const SizedBox(height: 12),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final t in _toolkit)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: p.surface,
              border: Border.all(color: p.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(t, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.muted)),
          ),
      ]),
    ]);
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title, text;
  const _ServiceCard(this.icon, this.title, this.text);
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    return _Card(
      hoverable: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(color: p.accentSoft, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: p.accent, size: 26),
        ),
        const SizedBox(height: 18),
        Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: p.ink)),
        const SizedBox(height: 8),
        Text(text, style: TextStyle(fontSize: 15, height: 1.6, color: p.muted)),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Case studies
// ─────────────────────────────────────────────────────────────────────────────

class _CaseCard extends StatelessWidget {
  final _Project project;
  const _CaseCard({required this.project});
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    return _Card(
      hoverable: true,
      padding: EdgeInsets.zero,
      onTap: () => Navigator.of(context).pushNamed('/project/${project.slug}'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        // Phone frame showing the first store screenshot (or the icon as a fallback).
        Container(
          height: 210,
          color: p.accentSoft,
          alignment: Alignment.bottomCenter,
          child: Container(
            width: 132, height: 184,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              border: Border(
                top: BorderSide(color: p.ink, width: 5),
                left: BorderSide(color: p.ink, width: 5),
                right: BorderSide(color: p.ink, width: 5),
              ),
            ),
            child: project.screenshots.isNotEmpty
                ? Image.asset(project.screenshots.first, fit: BoxFit.cover, alignment: Alignment.topCenter,
                    errorBuilder: (context, error, stack) => Icon(project.icon, color: p.accent, size: 34))
                : Icon(project.icon, color: p.accent, size: 34),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${project.company} · ${project.role}', style: TextStyle(fontSize: 13, color: p.subtle)),
            const SizedBox(height: 6),
            Text(project.name, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: p.ink)),
            const SizedBox(height: 10),
            Text(project.description, style: TextStyle(fontSize: 15, height: 1.6, color: p.muted)),
            const SizedBox(height: 16),
            Text(project.stack.join(' · '), style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.accent)),
            const SizedBox(height: 18),
            Text('View case study →', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: p.ink)),
          ]),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Experience
// ─────────────────────────────────────────────────────────────────────────────

class _JobCard extends StatelessWidget {
  final _Job job;
  const _JobCard({required this.job});
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final meta = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(job.period.toUpperCase(),
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: .4, color: job.current ? p.accent : p.subtle)),
      if (job.current) ...[
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: p.successSoft, borderRadius: BorderRadius.circular(6)),
          child: Text('Current', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.success)),
        ),
      ],
    ]);
    final body = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text.rich(TextSpan(children: [
        TextSpan(text: job.company, style: TextStyle(fontWeight: FontWeight.w800, color: p.ink)),
        TextSpan(text: '  ·  ${job.role}', style: TextStyle(fontWeight: FontWeight.w500, color: p.muted)),
      ]), style: const TextStyle(fontSize: 20)),
      const SizedBox(height: 10),
      Text(job.detail, style: TextStyle(fontSize: 15, height: 1.6, color: p.muted)),
      const SizedBox(height: 14),
      Wrap(spacing: 6, runSpacing: 6, children: [
        for (final h in job.highlights)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: p.accentSoft, borderRadius: BorderRadius.circular(999)),
            child: Text(h, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.accent)),
          ),
      ]),
    ]);
    return _Card(
      hoverable: true,
      child: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth < 640) {
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [meta, const SizedBox(height: 12), body]);
        }
        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 200, child: meta),
          const SizedBox(width: 24),
          Expanded(child: body),
        ]);
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Process
// ─────────────────────────────────────────────────────────────────────────────

class _Process extends StatelessWidget {
  const _Process();
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    const steps = [
      ('1 · Understand', 'Requirements, users and edge cases.'),
      ('2 · Architect', 'State management and API contracts.'),
      ('3 · Build & test', 'Responsive UI, integrations and QA.'),
      ('4 · Release', 'Play Console and App Store Connect.'),
    ];
    return _ResponsiveGrid(
      minItemWidth: 220,
      children: [
        for (var i = 0; i < steps.length; i++)
          Container(
            padding: const EdgeInsets.only(top: 18),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: i == 0 ? p.accent : p.strongBorder, width: 3)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(steps[i].$1, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: p.ink)),
              const SizedBox(height: 8),
              Text(steps[i].$2, style: TextStyle(fontSize: 15, height: 1.6, color: p.muted)),
            ]),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Contact
// ─────────────────────────────────────────────────────────────────────────────

class _ContactBand extends StatefulWidget {
  final Future<void> Function(String url) onOpen;
  const _ContactBand({super.key, required this.onOpen});
  @override
  State<_ContactBand> createState() => _ContactBandState();
}

class _ContactBandState extends State<_ContactBand> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  /// No backend: opens the visitor's mail app with the message pre-filled.
  void _send() {
    if (!(_form.currentState?.validate() ?? false)) return;
    final subject = 'Portfolio enquiry from ${_name.text.trim()}';
    final body = '${_message.text.trim()}\n\n— ${_name.text.trim()} (${_email.text.trim()})';
    widget.onOpen('mailto:${Profile.email}?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}');
  }

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final compact = MediaQuery.sizeOf(context).width < 700;

    InputDecoration field(String label) => InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: p.bandMuted, fontSize: 14),
          floatingLabelStyle: TextStyle(color: p.bandMuted),
          filled: true,
          fillColor: p.bandField,
          contentPadding: const EdgeInsets.all(14),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: p.bandFieldBorder)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF60A5FA), width: 1.5)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFFCA5A5))),
          focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFFCA5A5), width: 1.5)),
          errorStyle: const TextStyle(color: Color(0xFFFCA5A5)),
        );
    const fieldText = TextStyle(color: Colors.white, fontSize: 15);

    Widget link(IconData icon, String label, String url) => InkWell(
          onTap: () => widget.onOpen(url),
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Flexible(child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500))),
            ]),
          ),
        );

    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Let’s discuss your project',
          style: TextStyle(fontSize: compact ? 28 : 36, fontWeight: FontWeight.w800, letterSpacing: -1, color: Colors.white, height: 1.15)),
      const SizedBox(height: 14),
      Text('I’m open to Flutter roles and product work, and usually reply within one working day.',
          style: TextStyle(fontSize: 16, height: 1.6, color: p.bandMuted)),
      const SizedBox(height: 24),
      link(Icons.mail_outline, Profile.email, 'mailto:${Profile.email}'),
      link(Icons.chat_bubble_outline, 'WhatsApp', Profile.whatsapp),
      link(Icons.link, 'LinkedIn', Profile.linkedin),
      if (Profile.github.isNotEmpty) link(Icons.code, 'GitHub', Profile.github),
    ]);

    final form = Form(
      key: _form,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TextFormField(
          controller: _name,
          style: fieldText,
          cursorColor: Colors.white,
          decoration: field('Name'),
          textInputAction: TextInputAction.next,
          validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _email,
          style: fieldText,
          cursorColor: Colors.white,
          decoration: field('Email'),
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          validator: (v) => (v == null || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) ? 'Please enter a valid email' : null,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _message,
          style: fieldText,
          cursorColor: Colors.white,
          decoration: field('Message'),
          minLines: 3,
          maxLines: 6,
          validator: (v) => (v == null || v.trim().isEmpty) ? 'Please write a short message' : null,
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _send,
          style: FilledButton.styleFrom(
            backgroundColor: p.accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          child: const Text('Send message'),
        ),
      ]),
    );

    return Container(
      padding: EdgeInsets.all(compact ? 28 : 48),
      decoration: BoxDecoration(
        color: p.band,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.band == _Palette.dark.band ? p.border : Colors.transparent),
      ),
      child: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth < 760) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [info, const SizedBox(height: 32), form]);
        }
        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: info),
          const SizedBox(width: 40),
          Expanded(child: form),
        ]);
      }),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final style = TextStyle(fontSize: 13, color: p.subtle);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 16,
        runSpacing: 8,
        children: [
          Text('© ${DateTime.now().year} ${Profile.name}', style: style),
          Text('Designed & built with Flutter', style: style.copyWith(color: p.accent, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
