import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Connection status for devices and friends
enum ConnectionStatus { online, offline, unknown }

/// A circular dot indicator showing online/offline/unknown status.
/// Uses semantic colors: green for online, gray for offline.
/// Requirements: 3.2, 8.3
class StatusIndicator extends StatelessWidget {
  const StatusIndicator({
    super.key,
    required this.status,
    this.size = 10.0,
    this.showPulse = false,
  });

  /// The connection status to display
  final ConnectionStatus status;

  /// Size of the indicator dot
  final double size;

  /// Whether to show a pulse animation for online status
  final bool showPulse;

  Color get _statusColor {
    switch (status) {
      case ConnectionStatus.online:
        return AppColors.online;
      case ConnectionStatus.offline:
        return AppColors.offline;
      case ConnectionStatus.unknown:
        return AppColors.unknown;
    }
  }

  @override
  Widget build(BuildContext context) {
    final indicator = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _statusColor,
        shape: BoxShape.circle,
        boxShadow: status == ConnectionStatus.online
            ? [
                BoxShadow(
                  color: _statusColor.withValues(alpha: 0.4),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
    );

    if (showPulse && status == ConnectionStatus.online) {
      return _PulsingIndicator(
        color: _statusColor,
        size: size,
        child: indicator,
      );
    }

    return indicator;
  }
}

/// Animated pulsing effect for online status
class _PulsingIndicator extends StatefulWidget {
  const _PulsingIndicator({
    required this.color,
    required this.size,
    required this.child,
  });

  final Color color;
  final double size;
  final Widget child;

  @override
  State<_PulsingIndicator> createState() => _PulsingIndicatorState();
}

class _PulsingIndicatorState extends State<_PulsingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size * 2,
      height: widget.size * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Container(
                width: widget.size + (widget.size * _animation.value),
                height: widget.size + (widget.size * _animation.value),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color
                      .withValues(alpha: 0.3 * (1 - _animation.value)),
                ),
              );
            },
          ),
          widget.child,
        ],
      ),
    );
  }
}
