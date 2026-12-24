import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../localization/app_strings.dart';
import '../theme/ink_theme.dart';

class Links {
  static const email = 'thabitbudeir0@gmail.com';
  static const linkedin = 'https://www.linkedin.com/in/thabit-budeir-772ba242a';
  static const github = 'https://github.com/thabitbudeir';
  static const behance = 'https://www.behance.net/thabitbudeir1';
  static const phone = '+963954429747';
  static const site = 'https://thabitbudeir.github.io/thabit-portfolio/';

  /// Resolved against the page, so it works under any base href. Raise `v` with
  /// every new CV: browsers keep showing the old file while its address is the same.
  static String get cv => kIsWeb
      ? Uri.base.resolve('assets/assets/Thabit_Budeir_CV_EN.pdf?v=3').toString()
      : '${site}assets/assets/Thabit_Budeir_CV_EN.pdf?v=3';

  static Future<void> open(BuildContext context, String url) async {
    var ok = false;
    try {
      ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
    if (!ok && context.mounted) {
      await Clipboard.setData(
        ClipboardData(text: url.replaceFirst(RegExp('^(mailto|tel):'), '')),
      );
      if (context.mounted) toast(context, AppStrings.linkFailed);
    }
  }

  static Future<void> copyEmail(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: email));
    if (context.mounted) toast(context, AppStrings.emailCopied);
  }
}

void toast(BuildContext context, String message) {
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: InkColors.dock,
        width: 340,
        elevation: 0,
        duration: const Duration(seconds: 3),
        shape: const StadiumBorder(),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: context.body(size: 14, color: Colors.white),
        ),
      ),
    );
}
