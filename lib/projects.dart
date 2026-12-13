part of 'main.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Project data (cards on the home page + detail pages at /project/<slug>)
// ─────────────────────────────────────────────────────────────────────────────

/// One numbered highlight on a project's detail page.
class _Highlight {
  final String title, detail;
  const _Highlight(this.title, this.detail);
}

class _Project {
  final String name, company, role, description;
  final List<String> stack;
  final IconData icon;
  final bool featured;

  // ---- Detail page (optional fields are hidden when null) ----
  final String? overview; // "About the project"; falls back to [description].
  final String? year, platforms, team;
  final List<_Highlight> highlights;
  final String? challenge; // "Challenges & solutions" paragraph.

  /// Store links. Until set, the page shows "Play Store link coming soon".
  final String? playStoreUrl, appStoreUrl;

  /// Asset paths such as 'assets/projects/h2t_driver/1.webp'; register the
  /// folder under `assets:` in pubspec.yaml. Empty = grey placeholders.
  final List<String> screenshots;
  final String? coverImage; // Wide banner, e.g. the Play Store feature graphic.
  final String? iconImage; // App icon; falls back to [icon].

  const _Project(this.name, this.company, this.role, this.description, this.stack, this.icon, {
    this.featured = false,
    this.overview,
    this.year,
    this.platforms,
    this.team,
    this.highlights = const [],
    this.challenge,
    this.playStoreUrl,
    this.appStoreUrl,
    this.screenshots = const [],
    this.coverImage,
    this.iconImage,
  });

  /// URL id, e.g. 'united-corporate-cars' → /project/united-corporate-cars.
  String get slug => name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-');
}

_Project? _projectBySlug(String slug) {
  for (final p in _projects) {
    if (p.slug == slug) return p;
  }
  return null;
}

const _projects = [
  _Project('H2T Admin', 'Unitas Pro', 'Sole developer',
      'Admin workflows for drivers, users, vehicles, bookings and vehicle assignment, with real-time driver map tracking and FCM notifications.',
      ['Flutter', 'MVP', 'Google Maps', 'GPS', 'FCM'], Icons.admin_panel_settings_outlined, featured: true,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.h2tadmin.app',
      iconImage: 'assets/projects/h2t_admin/icon.webp',
      screenshots: ['assets/projects/h2t_admin/1.webp', 'assets/projects/h2t_admin/2.webp', 'assets/projects/h2t_admin/3.webp', 'assets/projects/h2t_admin/4.webp', 'assets/projects/h2t_admin/5.webp'],
      year: '2025',
      highlights: [
        _Highlight('Fleet & booking management', 'Manage drivers, users, vehicles and bookings, and assign vehicles to drivers.'),
        _Highlight('Real-time driver map', 'Track every driver live on Google Maps.'),
        _Highlight('Push notifications', 'FCM notifications keep admins up to date on booking activity.'),
      ]),
  _Project('United Corporate Cars', 'Unitas Pro', 'Sole developer',
      'Customer cab-booking app with login, profile, booking status, ride history, Stripe payments and live GPS.',
      ['Flutter', 'MVP', 'Stripe', 'GPS'], Icons.directions_car_outlined, featured: true,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.unitedcorporatecars.customers',
      iconImage: 'assets/projects/united_corporate_cars/icon.webp',
      screenshots: ['assets/projects/united_corporate_cars/1.webp', 'assets/projects/united_corporate_cars/2.webp', 'assets/projects/united_corporate_cars/3.webp', 'assets/projects/united_corporate_cars/4.webp', 'assets/projects/united_corporate_cars/5.webp'],
      year: '2025',
      highlights: [
        _Highlight('Cab booking', 'Book rides and follow their status.'),
        _Highlight('Stripe payments', 'Stripe payment workflows built into the booking flow.'),
        _Highlight('Live GPS & ride history', 'Track the ride live and review past rides.'),
      ]),
  _Project('Miko', 'Apptechies', 'Flutter developer',
      'Smart-device app enhancements with Wi-Fi/Bluetooth connectivity via native Method Channels and the Tuya SDK.',
      ['Flutter', 'GetX', 'Tuya SDK', 'Method Channels', 'PayPal', 'Google Ads', 'Subscriptions', 'In-app purchases'], Icons.devices_other_outlined, featured: true,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.shopmiko.app',
      iconImage: 'assets/projects/miko/icon.webp',
      screenshots: ['assets/projects/miko/1.webp', 'assets/projects/miko/2.webp', 'assets/projects/miko/3.webp', 'assets/projects/miko/4.webp', 'assets/projects/miko/5.webp', 'assets/projects/miko/6.webp'],
      year: '2025',
      team: 'With native Android/iOS devs',
      highlights: [
        _Highlight('Device connectivity', 'Wi-Fi and Bluetooth pairing through native Method Channels.'),
        _Highlight('Tuya SDK', 'Smart-device control via the Tuya SDK.'),
        _Highlight('Firebase & Stripe', 'Firebase and Stripe workflows.'),
      ]),
  _Project('H2T Driver', 'Unitas Pro', 'Sole developer',
      'Driver authentication, booking offers and trip management with live and background location tracking.',
      ['Flutter', 'MVP', 'REST APIs', 'Background GPS'], Icons.local_taxi_outlined,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.h2tdriver.app',
      iconImage: 'assets/projects/h2t_driver/icon.webp',
      screenshots: ['assets/projects/h2t_driver/1.webp', 'assets/projects/h2t_driver/2.webp', 'assets/projects/h2t_driver/3.webp', 'assets/projects/h2t_driver/4.webp', 'assets/projects/h2t_driver/5.webp'],
      year: '2025',
      overview: 'Driver authentication, booking offers and trip management with live and background location tracking. Built as the field-side companion to the H2T Admin dispatch panel.',
      highlights: [
        _Highlight('Background location tracking', 'Position updates keep flowing to dispatch even when the app is in the background.'),
        _Highlight('Booking offers', 'Drivers receive booking offers and accept or decline them.'),
        _Highlight('Trip management', 'Run each trip from pickup to drop-off.'),
      ]),
  _Project('BigText Board', 'Unitas Pro', 'Sole developer',
      'Digital passenger pickup signage with configurable text, fonts, colours, backgrounds, subscriptions and ads.',
      ['Flutter', 'MVP', 'Play Billing', 'PayPal', 'Google Ads', 'Subscriptions', 'In-app purchases'], Icons.signpost_outlined,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.bigtext.board',
      iconImage: 'assets/projects/bigtext_board/icon.webp',
      screenshots: ['assets/projects/bigtext_board/1.webp', 'assets/projects/bigtext_board/2.webp', 'assets/projects/bigtext_board/3.webp', 'assets/projects/bigtext_board/4.webp', 'assets/projects/bigtext_board/5.webp'],
      year: '2025',
      highlights: [
        _Highlight('Customisable signage', 'Configure text, fonts, colours and backgrounds for pickup boards.'),
        _Highlight('Subscriptions & payments', 'Subscriptions and in-app purchases via Play Billing, plus PayPal payments.'),
        _Highlight('Google Ads', 'Google Ads integration for monetisation.'),
      ]),
  _Project('Dove Blasters', 'Webgarh Solutions', 'Flutter developer',
      'Property listings, details, cart and booking workflows with Mapbox, SQLite and Stripe integration.',
      ['Flutter', 'GetX', 'Mapbox', 'SQLite', 'Stripe'], Icons.home_work_outlined,
      highlights: [
        _Highlight('Property listings', 'Browse listings and property details.'),
        _Highlight('Cart & booking', 'Cart and booking workflows with Stripe payments.'),
        _Highlight('Maps & local data', 'Mapbox maps and SQLite local storage.'),
      ]),
  _Project('Medical Labs', 'Webgarh Solutions', 'Flutter developer',
      'Medical sample-collector location tracking, sample information and status updates with Firebase Authentication.',
      ['Flutter', 'Provider', 'Firebase', 'Mapbox'], Icons.medical_services_outlined,
      highlights: [
        _Highlight('Collector tracking', 'Location tracking for sample collectors on Mapbox.'),
        _Highlight('Sample status', 'Sample information and status updates.'),
        _Highlight('Secure sign-in', 'Firebase Authentication.'),
      ]),
  _Project('GeoFx', 'Webgarh Solutions', 'Flutter developer',
      'Responsive event PWA with geofencing to detect configured locations and trigger background audio.',
      ['Flutter Web', 'PWA', 'Provider', 'Geofencing'], Icons.map_outlined,
      platforms: 'Web · PWA',
      highlights: [
        _Highlight('Geofencing', 'Detects when users enter configured locations.'),
        _Highlight('Background audio', 'Location triggers start audio playback.'),
        _Highlight('Responsive PWA', 'Installable Flutter Web app that adapts to any screen.'),
      ]),
  _Project('Shiur Cloud', 'Webgarh Solutions', 'Flutter developer',
      'Audio, video and PDF streaming and downloads with AWS storage, Firebase Authentication and offline caching.',
      ['Flutter', 'Firebase', 'AWS', 'SQLite'], Icons.cloud_outlined,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=cloud.shiur.rlopiansky',
      iconImage: 'assets/projects/shiur_cloud/icon.webp',
      screenshots: ['assets/projects/shiur_cloud/1.webp', 'assets/projects/shiur_cloud/2.webp', 'assets/projects/shiur_cloud/3.webp', 'assets/projects/shiur_cloud/4.webp'],
      highlights: [
        _Highlight('Media streaming', 'Stream and download audio, video and PDFs from AWS storage.'),
        _Highlight('Offline caching', 'SQLite-backed caching for offline access.'),
        _Highlight('Secure sign-in', 'Firebase Authentication.'),
      ]),
  _Project('8 Min Daf', 'Webgarh Solutions', 'Flutter developer',
      'Daily 8-minute Daf Yomi clips by R’ Eli Stefansky — a clear, concise synopsis of each daf, enhanced with pictures, videos and charts.',
      ['Flutter', 'Firebase', 'AWS', 'SQLite'], Icons.menu_book_outlined,
      playStoreUrl: 'https://play.google.com/store/apps/details?id=cloud.shiur.daf8min',
      iconImage: 'assets/projects/eight_min_daf/icon.webp',
      screenshots: ['assets/projects/eight_min_daf/1.jpg', 'assets/projects/eight_min_daf/2.jpg', 'assets/projects/eight_min_daf/3.jpg', 'assets/projects/eight_min_daf/4.jpg'],
      highlights: [
        _Highlight('Daily 8-minute clips', 'A short, clear synopsis of each day’s daf.'),
        _Highlight('Rich media', 'Lessons enhanced with pictures, videos and charts.'),
        _Highlight('Downloads', 'Save shiurim to the device and listen offline.'),
      ]),
];
