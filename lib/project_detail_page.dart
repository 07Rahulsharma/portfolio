part of 'main.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Project detail page (design 2 · info sidebar)
// Left: info card (icon, name, store links, meta, tech).
// Right: cover (when set), about, screenshots, highlights, challenges.
// Stacks into one column below 900px.
// ─────────────────────────────────────────────────────────────────────────────

class _ProjectDetailPage extends StatelessWidget {
  final _Project project;
  final VoidCallback onToggleTheme;
  const _ProjectDetailPage({required this.project, required this.onToggleTheme});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _back(BuildContext context) {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      nav.pushReplacementNamed('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Title(
      title: '${project.name} | ${Profile.name}',
      color: p.accent,
      child: Scaffold(
        body: SelectionArea(
          child: CustomScrollView(slivers: [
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
                child: Row(children: [
                  TextButton.icon(
                    onPressed: () => _back(context),
                    style: TextButton.styleFrom(
                      foregroundColor: p.ink,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('Back to case studies'),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
                    onPressed: onToggleTheme,
                    color: p.muted,
                    icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
                  ),
                ]),
              ),
            ),
            SliverToBoxAdapter(
              child: _Constrained(
                child: Padding(
                  padding: const EdgeInsets.only(top: 32, bottom: 32),
                  child: LayoutBuilder(builder: (context, c) {
                    final wide = c.maxWidth >= 900;
                    final info = _ProjectInfoCard(project: project, onOpen: _open);
                    final main = _ProjectStory(project: project, wide: wide);
                    if (!wide) {
                      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        info, const SizedBox(height: 40), main,
                      ]);
                    }
                    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      SizedBox(width: 330, child: info),
                      const SizedBox(width: 40),
                      Expanded(child: main),
                    ]);
                  }),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: _Constrained(child: _Footer())),
          ]),
        ),
      ),
    );
  }
}

class _ProjectInfoCard extends StatelessWidget {
  final _Project project;
  final Future<void> Function(String url) onOpen;
  const _ProjectInfoCard({required this.project, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final meta = <(String, String)>[
      ('Role', project.role),
      ('Company', project.company),
      if (project.year != null) ('Year', project.year!),
      if (project.platforms != null) ('Platform', project.platforms!),
      if (project.team != null) ('Team', project.team!),
    ];
    final play = project.playStoreUrl;
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));

    return _Card(
      elevated: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: 80, height: 80,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(color: p.accentSoft, borderRadius: BorderRadius.circular(20)),
            // App logo when available; the project icon otherwise, or if the
            // logo file fails to load.
            child: project.iconImage != null
                ? Image.asset(project.iconImage!, fit: BoxFit.cover,
                    frameBuilder: (context, child, frame, sync) => sync || frame != null
                        ? child
                        : Icon(project.icon, color: p.accent, size: 38),
                    errorBuilder: (context, error, stack) => Icon(project.icon, color: p.accent, size: 38))
                : Icon(project.icon, color: p.accent, size: 38),
          ),
        ),
        const SizedBox(height: 20),
        Text(project.name,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -1, height: 1.15, color: p.ink)),
        const SizedBox(height: 6),
        Text(project.company, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: p.accent)),
        const SizedBox(height: 22),
        FilledButton.icon(
          onPressed: play == null ? null : () => onOpen(play),
          style: FilledButton.styleFrom(
            backgroundColor: p.ink,
            foregroundColor: p.surface,
            disabledBackgroundColor: p.tile,
            disabledForegroundColor: p.subtle,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: shape,
            textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(play == null ? 'Play Store link coming soon' : 'Get it on Play Store'),
        ),
        if (project.appStoreUrl != null) ...[
          const SizedBox(height: 10),
          _SecondaryButton('Download on App Store', () => onOpen(project.appStoreUrl!), icon: Icons.apple),
        ],
        const SizedBox(height: 24),
        LayoutBuilder(builder: (context, c) {
          final itemWidth = (c.maxWidth - 12) / 2;
          return Wrap(spacing: 12, runSpacing: 16, children: [
            for (final (label, value) in meta)
              SizedBox(
                width: itemWidth,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: TextStyle(fontSize: 12, color: p.subtle)),
                  const SizedBox(height: 4),
                  Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: p.ink)),
                ]),
              ),
          ]);
        }),
        const SizedBox(height: 22),
        Divider(height: 1, color: p.border),
        const SizedBox(height: 20),
        Text('BUILT WITH', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1, color: p.subtle)),
        const SizedBox(height: 12),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final s in project.stack)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: p.accentSoft, borderRadius: BorderRadius.circular(8)),
              child: Text(s, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.accent)),
            ),
        ]),
      ]),
    );
  }
}

class _ProjectStory extends StatelessWidget {
  final _Project project;
  final bool wide;
  const _ProjectStory({required this.project, required this.wide});

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    final body = TextStyle(fontSize: 17, height: 1.75, color: p.muted);

    Widget heading(String text) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(text, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -.5, color: p.ink)),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      // Cover banner, only when one is set.
      if (project.coverImage != null) ...[
        AspectRatio(
          aspectRatio: 2,
          child: ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset(project.coverImage!, fit: BoxFit.cover)),
        ),
        const SizedBox(height: 44),
      ],
      heading('About the project'),
      Text(project.overview ?? project.description, style: body),
      // Only for projects that have screenshots.
      if (project.screenshots.isNotEmpty) ...[
        const SizedBox(height: 44),
        heading('Screenshots'),
        _ScreenshotCarousel(paths: project.screenshots, height: wide ? 440 : 360),
      ],
      if (project.highlights.isNotEmpty) ...[
        const SizedBox(height: 44),
        heading('Highlights'),
        for (var i = 0; i < project.highlights.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _HighlightTile(index: i + 1, highlight: project.highlights[i]),
        ],
      ],
      if (project.challenge != null) ...[
        const SizedBox(height: 44),
        heading('Challenges & solutions'),
        Text(project.challenge!, style: body),
      ],
    ]);
  }
}

class _ImagePlaceholder extends StatelessWidget {
  final String label;
  const _ImagePlaceholder({required this.label});
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: p.accentSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: p.border),
      ),
      child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.subtle)),
    );
  }
}

/// Screenshots in a single horizontal row. Slides by swipe, mouse/trackpad
/// drag, or the arrow buttons; tapping one opens a full-screen viewer.
class _ScreenshotCarousel extends StatefulWidget {
  final List<String> paths;
  final double height;
  const _ScreenshotCarousel({required this.paths, required this.height});

  @override
  State<_ScreenshotCarousel> createState() => _ScreenshotCarouselState();
}

class _ScreenshotCarouselState extends State<_ScreenshotCarousel> {
  static const _gap = 14.0;
  final _controller = ScrollController();
  bool _canBack = false, _canForward = false;

  double get _itemWidth => widget.height * 9 / 19.5;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateArrows);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateArrows());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateArrows() {
    if (!_controller.hasClients) return;
    final pos = _controller.position;
    final back = pos.pixels > 1, forward = pos.pixels < pos.maxScrollExtent - 1;
    if (back != _canBack || forward != _canForward) {
      setState(() {
        _canBack = back;
        _canForward = forward;
      });
    }
  }

  void _slide(int direction) {
    final pos = _controller.position;
    final step = (pos.viewportDimension - _itemWidth).clamp(_itemWidth + _gap, double.infinity);
    _controller.animateTo(
      (pos.pixels + direction * step).clamp(0.0, pos.maxScrollExtent),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    Widget arrow(IconData icon, String tip, bool enabled, int dir) => IconButton.outlined(
          tooltip: tip,
          onPressed: enabled ? () => _slide(dir) : null,
          style: IconButton.styleFrom(
            backgroundColor: p.surface,
            foregroundColor: p.ink,
            disabledBackgroundColor: p.surface,
            disabledForegroundColor: p.strongBorder,
            side: BorderSide(color: p.border),
          ),
          icon: Icon(icon, size: 20),
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SizedBox(
        height: widget.height,
        child: ScrollConfiguration(
          // Let mouse and trackpad drag the row on web/desktop as well.
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad, PointerDeviceKind.stylus},
            scrollbars: false,
          ),
          child: ListView.separated(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            itemCount: widget.paths.length,
            separatorBuilder: (context, i) => const SizedBox(width: _gap),
            itemBuilder: (context, i) => SizedBox(
              width: _itemWidth,
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _showViewer(context, i),
                  child: Image.asset(widget.paths[i], fit: BoxFit.cover, alignment: Alignment.topCenter,
                      // Tinted box while the image loads or if it fails.
                      frameBuilder: (context, child, frame, sync) =>
                          sync || frame != null ? child : const _ImagePlaceholder(label: ''),
                      errorBuilder: (context, error, stack) => const _ImagePlaceholder(label: '')),
                ),
              ),
            ),
          ),
        ),
      ),
      if (_canBack || _canForward) ...[
        const SizedBox(height: 16),
        Row(children: [
          Text('${widget.paths.length} screenshots · drag or use the arrows',
              style: TextStyle(fontSize: 13, color: p.subtle)),
          const Spacer(),
          arrow(Icons.chevron_left_rounded, 'Previous', _canBack, -1),
          const SizedBox(width: 8),
          arrow(Icons.chevron_right_rounded, 'Next', _canForward, 1),
        ]),
      ],
    ]);
  }

  /// Full-screen viewer: swipe between screenshots, pinch/scroll to zoom.
  void _showViewer(BuildContext context, int initial) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .88),
      builder: (context) => Stack(children: [
        PageView.builder(
          controller: PageController(initialPage: initial),
          itemCount: widget.paths.length,
          itemBuilder: (_, i) => InteractiveViewer(
            child: Center(child: Padding(padding: const EdgeInsets.all(32), child: Image.asset(widget.paths[i]))),
          ),
        ),
        Positioned(
          top: 16, right: 16,
          child: IconButton.filledTonal(
            tooltip: 'Close',
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close),
          ),
        ),
      ]),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  final int index;
  final _Highlight highlight;
  const _HighlightTile({required this.index, required this.highlight});

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    return _Card(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 28, height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle),
          child: Text('$index', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(highlight.title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: p.ink)),
            const SizedBox(height: 4),
            Text(highlight.detail, style: TextStyle(fontSize: 15, height: 1.5, color: p.muted)),
          ]),
        ),
      ]),
    );
  }
}
