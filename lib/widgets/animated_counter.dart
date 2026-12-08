import 'package:material_ui/material_ui.dart';

import '../utils/constants.dart';
import 'bounce_tap.dart';
import 'progress_ring.dart';

class AnimatedCounter extends StatefulWidget {
  final int initialValue;
  final int maxValue;
  final Duration animationDuration;
  final Color? primaryColor;
  final ValueChanged<int>? onChanged;

  const AnimatedCounter({
    super.key,
    this.initialValue = 0,
    this.maxValue = 100,
    this.animationDuration = const Duration(milliseconds: 300),
    this.primaryColor,
    this.onChanged,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue.clamp(0, widget.maxValue);
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _animation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animationDuration != widget.animationDuration) {
      _controller.duration = widget.animationDuration;
    }
    if (_value > widget.maxValue) {
      _value = widget.maxValue;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _change(int delta) {
    final next = (_value + delta).clamp(0, widget.maxValue);
    if (next == _value) {
      return;
    }
    setState(() {
      _value = next;
    });
    _controller.forward(from: 0);
    widget.onChanged?.call(_value);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final primary = widget.primaryColor ?? scheme.primary;
    final atMax = _value >= widget.maxValue;
    final progress = widget.maxValue == 0 ? 0.0 : _value / widget.maxValue;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.padding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<Color?>(
              tween: ColorTween(end: atMax ? scheme.error : primary),
              duration: widget.animationDuration,
              builder: (context, color, _) {
                return TweenAnimationBuilder<double>(
                  tween: Tween(end: progress),
                  duration: widget.animationDuration,
                  curve: Curves.easeInOut,
                  builder: (context, value, _) {
                    return ProgressRing(
                      value: value,
                      color: color ?? primary,
                      backgroundColor: scheme.surfaceContainerHighest,
                      child: ScaleTransition(
                        scale: _animation,
                        child: Semantics(
                          label: 'Значення лічильника',
                          value: '$_value',
                          child: Text(
                            '$_value',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 8),
            AnimatedSwitcher(
              duration: widget.animationDuration,
              child: atMax
                  ? Text(
                      'Максимум!',
                      key: const ValueKey('max'),
                      style: TextStyle(
                        color: scheme.error,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : Text(
                      'Ціль: ${widget.maxValue}',
                      key: const ValueKey('goal'),
                    ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _RoundButton(
                  icon: Icons.remove,
                  tooltip: 'Зменшити',
                  onTap: _value > 0 ? () => _change(-1) : null,
                ),
                const SizedBox(width: 24),
                _RoundButton(
                  icon: Icons.add,
                  tooltip: 'Збільшити',
                  onTap: atMax ? null : () => _change(1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  const _RoundButton({required this.icon, required this.tooltip, this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onTap != null;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        enabled: enabled,
        label: tooltip,
        child: BounceTap(
          onTap: onTap,
          child: CircleAvatar(
            radius: 26,
            backgroundColor:
                enabled ? scheme.primaryContainer : scheme.surfaceContainerHighest,
            child: Icon(
              icon,
              color: enabled ? scheme.onPrimaryContainer : scheme.outline,
            ),
          ),
        ),
      ),
    );
  }
}
