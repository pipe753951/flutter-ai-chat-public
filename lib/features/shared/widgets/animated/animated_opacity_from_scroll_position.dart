import 'package:flutter/material.dart';

/// Widget to animate opacity from scroll position, provided from [ScrollController]
class AnimatedOpacityFromScrollPosition extends StatefulWidget {
  /// Child to animate.
  final Widget child;

  /// [ScrollController] from [SettingsScaffold].
  final ScrollController scrollController;

  /// Maximum scroll to define opacity to 1.0 (or 0.0 if [reverseOpacity] is true).
  final double maxScroll;

  /// Reverse opacity: from 0.0 - 1.0 to 1.0 - 0.0
  final bool reverseOpacity;

  const AnimatedOpacityFromScrollPosition({
    super.key,
    required this.child,

    required this.scrollController,

    required this.maxScroll,
    this.reverseOpacity = false,
  });

  @override
  State<AnimatedOpacityFromScrollPosition> createState() =>
      _AnimatedOpacityFromScrollPositionState();
}

class _AnimatedOpacityFromScrollPositionState
    extends State<AnimatedOpacityFromScrollPosition> {
  /// Opacity of the text.
  late double widgetOpacity;

  @override
  void initState() {
    super.initState();

    widgetOpacity = widget.reverseOpacity ? 1.0 : 0.0;

    widget.scrollController.addListener(scrollControllerListener);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(scrollControllerListener);
    super.dispose();
  }

  void scrollControllerListener() {
    double scrollPosition = widget.scrollController.position.pixels;
    if (scrollPosition < 0) scrollPosition = 0;
    if (scrollPosition > widget.maxScroll) scrollPosition = widget.maxScroll;

    setState(() {
      // Calculate reversed opacity if allowed.
      if (widget.reverseOpacity) {
        widgetOpacity = 1 - (scrollPosition / widget.maxScroll).toDouble();
      } else {
        // Calculate opacity.
        widgetOpacity = (scrollPosition / widget.maxScroll).toDouble();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: widgetOpacity,
      duration: const Duration(),
      child: widget.child,
    );
  }
}
