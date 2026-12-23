import 'package:flutter/material.dart';

import 'ink_flood.dart';

/// Opens a page by letting its colour soak in from [origin].
class InkRoute<T> extends PageRouteBuilder<T> {
  InkRoute({
    required Color color,
    required Offset origin,
    required WidgetBuilder builder,
  }) : super(
         transitionDuration: const Duration(milliseconds: 950),
         reverseTransitionDuration: const Duration(milliseconds: 420),
         pageBuilder: (context, _, _) => builder(context),
         transitionsBuilder: (context, animation, _, child) {
           if (MediaQuery.disableAnimationsOf(context)) {
             return FadeTransition(opacity: animation, child: child);
           }
           final leaving = animation.status == AnimationStatus.reverse;
           return AnimatedBuilder(
             animation: animation,
             child: child,
             builder: (context, child) {
               final t = animation.value;
               if (leaving) return Opacity(opacity: t, child: child);
               final page = ((t - 0.62) / 0.38).clamp(0.0, 1.0);
               return Stack(
                 fit: StackFit.expand,
                 children: [
                   InkFlood(
                     t: Curves.easeInOutCubic.transform(
                       (t / 0.7).clamp(0.0, 1.0),
                     ),
                     origin: origin,
                     color: color,
                   ),
                   Opacity(
                     opacity: page,
                     child: Transform.translate(
                       offset: Offset(0, 26 * (1 - page)),
                       child: child,
                     ),
                   ),
                 ],
               );
             },
           );
         },
       );
}
