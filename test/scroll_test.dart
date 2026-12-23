import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portofalio/core/scroll/scroll_track.dart';

void main() {
  testWidgets('wheel notches add up and the page glides to the total', (
    tester,
  ) async {
    final controller = SmoothScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: SingleChildScrollView(
          controller: controller,
          physics: const ClampingScrollPhysics(),
          child: const SizedBox(height: 1000, width: 800),
        ),
      ),
    );
    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    mouse.hover(const Offset(400, 300));
    Future<void> notch(double d) =>
        tester.sendEventToBinding(mouse.scroll(Offset(0, d)));

    await notch(100);
    var last = 0.0;
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      expect(controller.offset, greaterThanOrEqualTo(last));
      last = controller.offset;
    }
    expect(last, inExclusiveRange(0, 100));
    await notch(100);
    await tester.pumpAndSettle();
    expect(controller.offset, 200);

    // Never past the end, and still responsive afterwards.
    await notch(5000);
    await tester.pumpAndSettle();
    expect(controller.offset, controller.position.maxScrollExtent);
    await notch(-100);
    await tester.pumpAndSettle();
    expect(controller.offset, controller.position.maxScrollExtent - 100);
  });
}
