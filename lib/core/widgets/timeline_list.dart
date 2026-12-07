import 'package:flutter/material.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/theme/status_colors.dart';
import 'package:roshita/core/utils/styles.dart';

enum TimelineStatus { done, current, upcoming }

class TimelineEntry {
  const TimelineEntry({
    required this.title,
    required this.status,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final TimelineStatus status;
}

/// Events from top to bottom, joined by a line.
class TimelineList extends StatelessWidget {
  const TimelineList({super.key, required this.entries});

  static const _dot = 28.0;

  final List<TimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final waiting = context.statusColors(StatusTone.moderate);

    Widget dot(TimelineStatus status) => Container(
      width: _dot,
      height: _dot,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: status == TimelineStatus.done ? colors.primary : null,
        border: Border.all(
          width: 2,
          color: switch (status) {
            TimelineStatus.done => colors.primary,
            TimelineStatus.current => waiting.solid,
            TimelineStatus.upcoming => colors.border,
          },
        ),
      ),
      child: switch (status) {
        TimelineStatus.done => Icon(
          Icons.check,
          size: 16,
          color: colors.onPrimary,
        ),
        TimelineStatus.current => Icon(
          Icons.circle,
          size: 10,
          color: waiting.solid,
        ),
        TimelineStatus.upcoming => null,
      },
    );

    return Column(
      children: [
        for (final (index, entry) in entries.indexed)
          Stack(
            children: [
              if (index < entries.length - 1)
                PositionedDirectional(
                  start: _dot / 2 - 1,
                  top: _dot,
                  bottom: 0,
                  width: 2,
                  child: ColoredBox(color: colors.border),
                ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    dot(entry.status),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.title,
                            style: Styles.smallParagraphSemiBold.copyWith(
                              color: entry.status == TimelineStatus.upcoming
                                  ? colors.textMuted
                                  : colors.textPrimary,
                            ),
                          ),
                          if (entry.subtitle != null)
                            Text(
                              entry.subtitle!,
                              style: Styles.caption.copyWith(
                                color: entry.status == TimelineStatus.current
                                    ? waiting.foreground
                                    : colors.textMuted,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }
}
