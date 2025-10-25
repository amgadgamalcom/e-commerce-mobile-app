import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class SliverPersistentHeaderCustomDelegate
    extends SliverPersistentHeaderDelegate {
  final Widget widget;
  final double height;
  SliverPersistentHeaderCustomDelegate({required this.widget, this.height = 0});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(
      width: double.infinity,
      height: kToolbarHeight + height,
      child: Center(child: widget),
    );
  }

  @override
  double get maxExtent => kToolbarHeight + height;

  @override
  double get minExtent => kToolbarHeight + height;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}

class NoScrollOnFocus extends SingleChildRenderObjectWidget {
  const NoScrollOnFocus({super.key, required Widget child})
      : super(child: child);

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _NoScrollOnFocusRenderObject();
  }
}

class _NoScrollOnFocusRenderObject extends RenderProxyBox {
  @override
  void showOnScreen({
    RenderObject? descendant,
    Rect? rect,
    Duration duration = Duration.zero,
    Curve curve = Curves.ease,
  }) {
    // Override default behavior: DO NOTHING
  }
}
