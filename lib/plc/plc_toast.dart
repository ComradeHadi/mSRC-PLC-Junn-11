import 'package:flutter/material.dart';

import 'plc_theme.dart';

/// Lightweight Toast implementation built on [Overlay].
///
/// We avoid pulling in `fluttertoast` so the existing `pubspec.yaml` is not
/// disturbed. The behaviour mimics a typical Android toast: a centered pill
/// at the bottom of the screen that fades out automatically.
class PlcToast {
  static OverlayEntry? _current;

  static void success(BuildContext context, String message) =>
      _show(context, message, PlcTheme.success, Icons.check_circle);

  static void error(BuildContext context, String message) =>
      _show(context, message, PlcTheme.danger, Icons.error_outline);

  static void info(BuildContext context, String message) =>
      _show(context, message, PlcTheme.primary, Icons.info_outline);

  static void _show(
    BuildContext context,
    String message,
    Color color,
    IconData icon, {
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    _current?.remove();
    final entry = OverlayEntry(
      builder: (ctx) => _ToastWidget(
        message: message,
        color: color,
        icon: icon,
        duration: duration,
      ),
    );
    _current = entry;
    overlay.insert(entry);

    Future.delayed(duration + const Duration(milliseconds: 350), () {
      if (_current == entry) {
        entry.remove();
        _current = null;
      }
    });
  }
}

class _ToastWidget extends StatefulWidget {
  final String message;
  final Color color;
  final IconData icon;
  final Duration duration;

  const _ToastWidget({
    required this.message,
    required this.color,
    required this.icon,
    required this.duration,
  });

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _offset = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(_opacity);
    _ctrl.forward();

    // Fade out before removal.
    Future.delayed(widget.duration, () {
      if (mounted) _ctrl.reverse();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return Positioned(
      left: 24,
      right: 24,
      bottom: media.padding.bottom + 32,
      child: SafeArea(
        child: SlideTransition(
          position: _offset,
          child: FadeTransition(
            opacity: _opacity,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(widget.icon, color: Colors.white, size: 22),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        widget.message,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
