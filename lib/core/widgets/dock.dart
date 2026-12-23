import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../localization/app_strings.dart';
import '../theme/ink_theme.dart';
import 'lightbox.dart' show RoundIcon;
import 'pressable.dart';

typedef DockItem = ({String label, VoidCallback go});

/// Navigation lives at the bottom: it stays under the thumb on phones and never
/// covers the top of a full-bleed scene.
class Dock extends StatelessWidget {
  final List<DockItem> items;
  final int active;
  final VoidCallback onHome;
  final VoidCallback onMenu;
  final VoidCallback onSummary;

  const Dock({
    super.key,
    required this.items,
    required this.active,
    required this.onHome,
    required this.onMenu,
    required this.onSummary,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final wide = context.vw >= 1080;
    return SafeArea(
      minimum: const EdgeInsets.only(bottom: 14, left: 12, right: 12),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: InkColors.dock.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: const Color(0x2EFFFFFF)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Pressable(
                label: AppStrings.navStart,
                focusColor: Colors.white,
                onTap: onHome,
                builder: (context, active, _) => AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: 44,
                  height: 44,
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active ? const Color(0xFF5A53E8) : InkColors.flood,
                  ),
                  child: Image.asset(
                    'assets/ink/monogram.png',
                    filterQuality: FilterQuality.medium,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              if (wide)
                for (final (i, item) in items.indexed)
                  _DockLink(
                    label: item.label,
                    selected: i == active,
                    onTap: item.go,
                  )
              else
                _DockLink(
                  label: AppStrings.menu,
                  icon: Icons.menu_rounded,
                  selected: false,
                  onTap: onMenu,
                ),
              Container(
                width: 1,
                height: 22,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                color: const Color(0x33FFFFFF),
              ),
              if (context.vw >= 480)
                _DockLink(
                  label: AppStrings.summary,
                  selected: false,
                  onTap: onSummary,
                ),
              for (final l in AppLanguage.values)
                if (l != app.language)
                  _DockLink(
                    label: l.short,
                    semantics: l.label,
                    selected: false,
                    tight: true,
                    onTap: () => app.setLanguage(l),
                  ),
              RoundIcon(
                icon: app.isDark
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
                label: app.isDark ? AppStrings.toLight : AppStrings.toDark,
                onTap: () => app.setDark(!app.isDark),
              ),
              if (wide) ...[
                const SizedBox(width: 4),
                RoundIcon(
                  icon: Icons.search_rounded,
                  label: '${AppStrings.menu} (Ctrl K)',
                  onTap: onMenu,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DockLink extends StatelessWidget {
  final String label;
  final String? semantics;
  final IconData? icon;
  final bool selected;
  final bool tight;
  final VoidCallback onTap;
  const _DockLink({
    required this.label,
    required this.selected,
    required this.onTap,
    this.semantics,
    this.icon,
    this.tight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      label: semantics ?? label,
      selected: selected,
      focusColor: Colors.white,
      onTap: onTap,
      builder: (context, active, _) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        height: 44,
        constraints: const BoxConstraints(minWidth: 40),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: tight ? 8 : 15),
        decoration: BoxDecoration(
          color: selected
              ? Colors.white
              : Colors.white.withValues(alpha: active ? 0.14 : 0),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: Colors.white),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: context.body(
                size: 14,
                weight: FontWeight.w400,
                height: 1.3,
                color: selected ? InkColors.dock : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
