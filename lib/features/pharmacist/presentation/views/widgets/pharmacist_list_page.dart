import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/core/widgets/screen_header.dart';
import 'package:roshita/core/widgets/scrollable_content.dart';
import 'package:roshita/features/pharmacist/presentation/views/widgets/pharmacist_load_view.dart';

/// A list page: a header, then what [builder] makes of the loaded data.
class PharmacistListPage<T> extends StatelessWidget {
  const PharmacistListPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.builder,
    this.above = const [],
    this.onBack,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final List<Widget> above;
  final VoidCallback? onBack;
  final Widget? trailing;
  final Widget Function(BuildContext context, T data) builder;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: context.read<LoadCubit<T>>().load,
      child: ScrollableContent(
        alwaysScrollable: true,
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: title, onBack: onBack, trailing: trailing),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: Styles.smallParagraphRegular.copyWith(
              color: context.colors.textMuted,
            ),
          ),
          const SizedBox(height: 16),
          ...above,
          PharmacistLoadView<T>(builder: builder),
        ],
      ),
    );
  }
}
