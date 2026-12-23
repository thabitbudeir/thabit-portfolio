import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../localization/app_strings.dart';
import '../theme/ink_theme.dart';

class Command {
  final IconData icon;
  final String label;
  final String keywords;
  final VoidCallback run;
  const Command(this.icon, this.label, this.run, [this.keywords = '']);
}

/// Site-wide menu: a searchable list on desktop, the main menu on phones.
Future<void> showCommandMenu(BuildContext context, List<Command> commands) {
  return showGeneralDialog<Command>(
    context: context,
    barrierDismissible: true,
    barrierLabel: AppStrings.close,
    barrierColor: const Color(0x990B0922),
    transitionDuration: const Duration(milliseconds: 200),
    transitionBuilder: (_, a, _, child) => FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0.03),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: child,
      ),
    ),
    pageBuilder: (_, _, _) => _CommandMenu(commands: commands),
  ).then((c) => c?.run());
}

class _CommandMenu extends StatefulWidget {
  final List<Command> commands;
  const _CommandMenu({required this.commands});

  @override
  State<_CommandMenu> createState() => _CommandMenuState();
}

class _CommandMenuState extends State<_CommandMenu> {
  static const _row = 50.0;
  final _scroll = ScrollController();
  String _query = '';
  int _at = 0;

  List<Command> get _hits {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widget.commands;
    return widget.commands
        .where((c) => '${c.label} ${c.keywords}'.toLowerCase().contains(q))
        .toList();
  }

  void _move(int by) {
    final n = _hits.length;
    if (n == 0) return;
    setState(() => _at = (_at + by) % n);
    if (_scroll.hasClients) {
      final top = _at * _row, view = _scroll.position.viewportDimension;
      final o = _scroll.offset;
      if (top < o) _scroll.jumpTo(top);
      if (top + _row > o + view) _scroll.jumpTo(top + _row - view);
    }
  }

  void _choose(Command c) => Navigator.of(context).pop(c);

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final hits = _hits;
    return SafeArea(
      child: Align(
        alignment: context.compact
            ? Alignment.bottomCenter
            : const Alignment(0, -0.35),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            12,
            12,
            12,
            12 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 580,
              maxHeight: context.vh * 0.72,
            ),
            child: Material(
              color: c.sheet,
              borderRadius: BorderRadius.circular(22),
              clipBehavior: Clip.antiAlias,
              child: CallbackShortcuts(
                bindings: {
                  const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                      _move(1),
                  const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                      _move(-1),
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
                      child: Row(
                        children: [
                          Icon(Icons.search_rounded, color: c.ink, size: 22),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              autofocus: !context.compact,
                              style: context.body(size: 16, color: c.text),
                              cursorColor: c.ink,
                              decoration: InputDecoration(
                                hintText: AppStrings.searchHint,
                                hintStyle: context.body(size: 15),
                                border: InputBorder.none,
                              ),
                              onChanged: (v) => setState(() {
                                _query = v;
                                _at = 0;
                              }),
                              onSubmitted: (_) {
                                if (hits.isNotEmpty) _choose(hits[_at]);
                              },
                            ),
                          ),
                          IconButton(
                            tooltip: AppStrings.close,
                            onPressed: () => Navigator.of(context).pop(),
                            icon: Icon(Icons.close_rounded, color: c.soft),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: c.line),
                    Flexible(
                      child: hits.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(28),
                              child: Text(
                                AppStrings.noResults,
                                style: context.body(size: 15),
                              ),
                            )
                          : ListView.builder(
                              controller: _scroll,
                              shrinkWrap: true,
                              itemExtent: _row,
                              padding: EdgeInsets.zero,
                              itemCount: hits.length,
                              itemBuilder: (context, i) => _CommandRow(
                                command: hits[i],
                                selected: i == _at,
                                onHover: () => setState(() => _at = i),
                                onTap: () => _choose(hits[i]),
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

class _CommandRow extends StatelessWidget {
  final Command command;
  final bool selected;
  final VoidCallback onHover;
  final VoidCallback onTap;
  const _CommandRow({
    required this.command,
    required this.selected,
    required this.onHover,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final fg = selected ? c.onInk : c.text;
    return Semantics(
      button: true,
      selected: selected,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onHover: (_) => selected ? null : onHover(),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ColoredBox(
            color: selected ? c.ink : Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  Icon(command.icon, size: 18, color: fg),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      command.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.body(
                        size: 15,
                        weight: FontWeight.w400,
                        color: fg,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
