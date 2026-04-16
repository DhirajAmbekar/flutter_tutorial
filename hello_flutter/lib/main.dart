import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio Gallery',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: const PortfolioGalleryPage(),
    );
  }
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final colorScheme = ColorScheme.fromSeed(
    brightness: brightness,
    seedColor: const Color(0xFF556DFF),
    surface: isDark ? const Color(0xFF0F172A) : Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: isDark ? const Color(0xFF09101D) : const Color(0xFFF4F7FB),
    textTheme: ThemeData(brightness: brightness).textTheme.apply(
          bodyColor: isDark ? const Color(0xFFEEF2FF) : const Color(0xFF182033),
          displayColor: isDark ? const Color(0xFFEEF2FF) : const Color(0xFF182033),
        ),
  );
}

class PortfolioGalleryPage extends StatelessWidget {
  const PortfolioGalleryPage({super.key});

  static const List<PortfolioItem> items = [
    PortfolioItem(
      title: 'Northstar visual refresh',
      description:
          'A refined identity system exploring bold gradients, editorial spacing, and a calmer hierarchy for a modern software brand.',
      category: 'Brand Identity',
      colors: [Color(0xFF556DFF), Color(0xFF66CCC1)],
    ),
    PortfolioItem(
      title: 'Operations dashboard concept',
      description:
          'A responsive admin interface study focused on dense information design, fast scanning, and visually balanced card composition.',
      category: 'Product Design',
      colors: [Color(0xFF8B5CF6), Color(0xFF06B6D4)],
    ),
    PortfolioItem(
      title: 'Signal and rhythm frames',
      description:
          'An experimental set of motion-inspired compositions using repetition, contrast, and warm gradients to suggest movement in static form.',
      category: 'Motion Study',
      colors: [Color(0xFFF97316), Color(0xFFFACC15)],
    ),
    PortfolioItem(
      title: 'Editorial landing page system',
      description:
          'A landing page exploration built around storytelling blocks, immersive hero treatments, and balanced modular sections.',
      category: 'Web Experience',
      colors: [Color(0xFF0F766E), Color(0xFF38BDF8)],
    ),
    PortfolioItem(
      title: 'Magazine-inspired content grid',
      description:
          'A content presentation study blending editorial rhythm with modern card structure for clearer reading and stronger visual cadence.',
      category: 'Editorial System',
      colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
    ),
    PortfolioItem(
      title: 'Health tracking app concept',
      description:
          'A mobile-first concept focused on calming color, clear information grouping, and touch-friendly card patterns for everyday use.',
      category: 'Mobile UI',
      colors: [Color(0xFF16A34A), Color(0xFF22C55E)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              isDark ? const Color(0x1F556DFF) : const Color(0x2E556DFF),
              Colors.transparent,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color.fromRGBO(15, 23, 42, 0.82)
                        : const Color.fromRGBO(255, 255, 255, 0.82),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: isDark
                          ? const Color.fromRGBO(170, 180, 202, 0.14)
                          : const Color.fromRGBO(24, 32, 51, 0.10),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? const Color.fromRGBO(2, 6, 23, 0.46)
                            : const Color.fromRGBO(24, 32, 51, 0.08),
                        blurRadius: 44,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Portfolio',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Selected work and visual explorations.',
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: Text(
                          'A polished gallery section that highlights brand systems, interfaces, editorial direction, and motion-inspired studies with a responsive layout that stays clean from desktop to mobile.',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: isDark ? const Color(0xFFAAB4CA) : const Color(0xFF5D667A),
                            height: 1.7,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          int columns = 1;
                          if (constraints.maxWidth >= 1024) {
                            columns = 3;
                          } else if (constraints.maxWidth >= 640) {
                            columns = 2;
                          }

                          final itemWidth = (constraints.maxWidth - ((columns - 1) * 22)) / columns;
                          final childAspectRatio = itemWidth / 350;

                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: items.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 22,
                              mainAxisSpacing: 22,
                              childAspectRatio: childAspectRatio,
                            ),
                            itemBuilder: (context, index) {
                              return PortfolioCard(item: items[index]);
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PortfolioItem {
  const PortfolioItem({
    required this.title,
    required this.description,
    required this.category,
    required this.colors,
  });

  final String title;
  final String description;
  final String category;
  final List<Color> colors;
}

class PortfolioCard extends StatefulWidget {
  const PortfolioCard({super.key, required this.item});

  final PortfolioItem item;

  @override
  State<PortfolioCard> createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State<PortfolioCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.basic,
      onShowHoverHighlight: (value) => setState(() => _hovering = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovering ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F172A) : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _hovering
                ? theme.colorScheme.primary.withValues(alpha: 0.28)
                : (isDark
                    ? const Color.fromRGBO(170, 180, 202, 0.14)
                    : const Color.fromRGBO(24, 32, 51, 0.10)),
          ),
          boxShadow: [
            BoxShadow(
              color: _hovering
                  ? (isDark
                      ? const Color.fromRGBO(2, 6, 23, 0.58)
                      : const Color.fromRGBO(24, 32, 51, 0.14))
                  : const Color.fromRGBO(24, 32, 51, 0.05),
              blurRadius: _hovering ? 34 : 24,
              offset: Offset(0, _hovering ? 18 : 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _PortfolioArtwork(colors: widget.item.colors),
              ),
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        widget.item.category,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      widget.item.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.item.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? const Color(0xFFAAB4CA) : const Color(0xFF5D667A),
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PortfolioArtwork extends StatelessWidget {
  const _PortfolioArtwork({required this.colors});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 26,
            left: 26,
            right: 26,
            bottom: 26,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(28),
              ),
            ),
          ),
          Positioned(
            top: 54,
            left: 54,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
          Positioned(
            top: 64,
            left: 198,
            right: 52,
            child: Container(
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Positioned(
            top: 106,
            left: 198,
            right: 82,
            child: Container(
              height: 18,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.52),
                borderRadius: BorderRadius.circular(9),
              ),
            ),
          ),
          Positioned(
            top: 136,
            left: 198,
            right: 112,
            child: Container(
              height: 18,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.34),
                borderRadius: BorderRadius.circular(9),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
