import 'package:flutter/services.dart';
import 'package:hospital_app/common/widgets/nav_botton_icon.dart';
import 'package:hospital_app/common/constants/app_icons.dart';
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class GlassmorphismBottomNavPage extends StatelessWidget {
  const GlassmorphismBottomNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const _GlassmorphismBottomNav(),
    );
  }
}

class NavItem {
  final AppSvgIcon icon;
  final String label;
  const NavItem(this.icon, this.label);
}

const items = [
  NavItem(AppSvgIcon(AppIcons.home), 'Home'),
  NavItem(AppSvgIcon(AppIcons.packages), 'Package'),
  NavItem(AppSvgIcon(AppIcons.appointment), 'Appointments'),
  NavItem(AppSvgIcon(AppIcons.profile), 'Profile'),
];

class _GlassmorphismBottomNav extends StatefulWidget {
  const _GlassmorphismBottomNav();
  @override
  State<_GlassmorphismBottomNav> createState() =>
      _GlassmorphismBottomNavState();
}

class _GlassmorphismBottomNavState extends State<_GlassmorphismBottomNav> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, //content behind the foating bar
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF00BFA5), Color(0xFF2962FF)],
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: ListView.builder(
              // bottom padding so last item isn't hidden by the nav bar
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
              itemCount: 20,
              itemBuilder: (_, i) => Card(
                color: Colors.white.withValues(alpha: 0.85),
                child: ListTile(
                  title: Text('${items[_index].label} item ${i + 1}'),
                  subtitle: const Text('Scroll me behind the glass bar'),
                ),
              ),
            ),
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 16 + MediaQuery.of(context).padding.bottom,
            child: GlassNavBar(
              items: items,
              currentIndex: _index,
              onTap: (i) => setState(() => _index = i),
            ),
          ),
        ],
      ),
    );
  }
}

class GlassNavBar extends StatefulWidget {
  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color selectedColor;

  const GlassNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.selectedColor = Colors.white,
  });

  @override
  State<GlassNavBar> createState() => _GlassNavBarState();
}

class _GlassNavBarState extends State<GlassNavBar> {
  static const double _pad = 6;
  static const double _border = 1; // Container adds this to the padding
  static const double _grow = 4; // how far the held pill grows (px)
  static const double _barScale = 1.05; // how much the whole bar magnifies

  final GlobalKey _barKey = GlobalKey();

  bool _dragging = false; // finger is down
  bool _moved = false; // finger has started sliding
  double _dragLeft = 0; // pill position while the finger is down
  double _itemW = 0;
  int _live = 0; // item currently under the pill while dragging

  void _follow(Offset globalPos) {
    final box = _barKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;
    final local = box.globalToLocal(globalPos);

    final maxLeft = _itemW * (widget.items.length - 1);
    // the pill is "stuck" to the finger: its center follows your finger
    final left = (local.dx - (_pad + _border) - _itemW / 2)
        .clamp(0.0, maxLeft)
        .toDouble();
    final idx = (left / _itemW).round().clamp(0, widget.items.length - 1);
    if (idx != _live) HapticFeedback.selectionClick();
    setState(() {
      _dragLeft = left;
      _live = idx;
    });
  }

  void _release() {
    if (!_dragging) return;
    final idx = _live;
    setState(() {
      _dragging = false;
      _moved = false;
    });
    // pill now glides to the icon below it
    if (idx != widget.currentIndex) widget.onTap(idx);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final n = widget.items.length;
        _itemW = (c.maxWidth - (_pad + _border) * 2) / n;

        final left = _dragging ? _dragLeft : widget.currentIndex * _itemW;
        final active = _dragging ? _live : widget.currentIndex;
        final grow = _dragging ? _grow : 0.0;

        // no animation while following the finger, smooth glide otherwise
        final pillDuration = (_dragging && _moved)
            ? Duration.zero
            : Duration(milliseconds: _dragging ? 150 : 350);

        return Listener(
          onPointerDown: (e) {
            _live = widget.currentIndex;
            setState(() => _dragging = true);
            _follow(e.position);
          },
          onPointerMove: (e) {
            if (!_moved) setState(() => _moved = true);
            _follow(e.position);
          },
          onPointerUp: (_) => _release(),
          onPointerCancel: (_) => _release(),
          child: AnimatedScale(
            scale: _dragging ? _barScale : 1.0, // whole bar lifts while held
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(34),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: AnimatedContainer(
                  key: _barKey,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  height: 76,
                  padding: const EdgeInsets.all(_pad),
                  decoration: BoxDecoration(
                    // glass gets a little brighter while held
                    color: Colors.white.withValues(
                      alpha: _dragging ? 0.24 : 0.18,
                    ),
                    borderRadius: BorderRadius.circular(34),
                    border: Border.all(
                      width: _border,
                      color: Colors.white.withValues(alpha: 0.35),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    clipBehavior:
                        Clip.none, // let the held pill grow into the padding
                    children: [
                      // ONE selection box, same width for every item
                      AnimatedPositioned(
                        duration: pillDuration,
                        curve: Curves.easeOutCubic,
                        // held: grows a few px on every side, but never past the bar
                        left: left - grow,
                        top: -grow,
                        bottom: -grow,
                        width: _itemW + grow * 2,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(
                              alpha: _dragging ? 0.42 : 0.30,
                            ),
                            borderRadius: BorderRadius.circular(28 + grow),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.45),
                            ),
                          ),
                        ),
                      ),

                      // icons + labels (always visible)
                      Row(
                        children: List.generate(n, (i) {
                          final isActive = i == active;
                          final color = isActive
                              ? widget.selectedColor
                              : Colors.white.withValues(alpha: 0.7);
                          final item = widget.items[i];
                          return Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // your custom SVG icon
                                AppSvgIcon(
                                  item.icon.path,
                                  color: color,
                                  size: 26,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  item.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: color,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
