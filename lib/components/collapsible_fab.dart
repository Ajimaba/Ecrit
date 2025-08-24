import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CollapsibleFab extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Widget child;

  const CollapsibleFab({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.backgroundColor,
    this.foregroundColor,
    required this.child,
  });

  @override
  State<CollapsibleFab> createState() => _CollapsibleFabState();
}

class _CollapsibleFabState extends State<CollapsibleFab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      value: 1.0,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.depth == 0) {
      if (notification is UserScrollNotification) {
        if (notification.direction == ScrollDirection.reverse &&
            _controller.status == AnimationStatus.completed) {
          _controller.reverse();
        } else if (notification.direction == ScrollDirection.forward &&
            _controller.status == AnimationStatus.dismissed) {
          _controller.forward();
        }
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: GestureDetector(
        onDoubleTap: () {
          if (_controller.status == AnimationStatus.dismissed) {
            _controller.forward();
          }
        },
        child: Stack(
          children: [
            widget.child,
            Positioned(
              right: 16.0,
              bottom: 16.0,
              child: ScaleTransition(
                scale: _expandAnimation,
                child: FloatingActionButton.extended(
                  onPressed: widget.onPressed,
                  icon: Icon(widget.icon),
                  label: Text(widget.label),
                  backgroundColor: widget.backgroundColor,
                  foregroundColor: widget.foregroundColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
