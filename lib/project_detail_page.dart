part of 'main.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Project detail page (design 2 · info sidebar)
// Left: info card (icon, name, store links, meta, tech).
// Right: cover, about, screenshots, highlights, challenges.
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
            child: project.iconImage != null
                ? Image.asset(project.iconImage!, fit: BoxFit.cover)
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
      // Cover banner: shown when set; skipped for apps that have real
      // screenshots, so no empty placeholder sits above them.
      if (project.coverImage != null || project.screenshots.isEmpty) ...[
        AspectRatio(
          aspectRatio: 2,
          child: project.coverImage != null
              ? ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset(project.coverImage!, fit: BoxFit.cover))
              : const _ImagePlaceholder(label: 'Cover image', radius: 14),
        ),
        const SizedBox(height: 44),
      ],
      heading('About the project'),
      Text(project.overview ?? project.description, style: body),
      const SizedBox(height: 44),
      heading('Screenshots'),
      _ScreenshotGrid(paths: project.screenshots, columns: wide ? 4 : 2),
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
  final double radius;
  const _ImagePlaceholder({required this.label, this.radius = 12});
  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(context);
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: p.accentSoft,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: p.border),
      ),
      child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.subtle)),
    );
  }
}

class _ScreenshotGrid extends StatelessWidget {
  final List<String> paths;
  final int columns;
  const _ScreenshotGrid({required this.paths, required this.columns});

  @override
  Widget build(BuildContext context) {
    final count = paths.isEmpty ? 4 : paths.length;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: count,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 9 / 19.5,
      ),
      itemBuilder: (context, i) {
        if (paths.isEmpty) return _ImagePlaceholder(label: 'Screenshot ${i + 1}');
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _showViewer(context, i),
            child: Image.asset(paths[i], fit: BoxFit.cover),
          ),
        );
      },
    );
  }

  /// Full-screen viewer: swipe between screenshots, pinch/scroll to zoom.
  void _showViewer(BuildContext context, int initial) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .88),
      builder: (context) => Stack(children: [
        PageView.builder(
          controller: PageController(initialPage: initial),
          itemCount: paths.length,
          itemBuilder: (_, i) => InteractiveViewer(
            child: Center(child: Padding(padding: const EdgeInsets.all(32), child: Image.asset(paths[i]))),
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
