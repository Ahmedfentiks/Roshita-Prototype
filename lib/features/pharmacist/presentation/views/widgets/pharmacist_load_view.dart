import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/theme/app_palette.dart';
import 'package:roshita/core/utils/context_extensions.dart';
import 'package:roshita/core/utils/styles.dart';
import 'package:roshita/features/pharmacist/presentation/views/helpers/pharmacist_labels.dart';

/// [LoadStateView] with the pharmacist's own explanations of a failure.
class PharmacistLoadView<T> extends StatelessWidget {
  const PharmacistLoadView({
    super.key,
    required this.builder,
    this.failed,
    this.shape = LoadingShape.list,
  });

  final Widget Function(BuildContext context, T data) builder;

  /// The layout of [builder]'s content, for the placeholder.
  final LoadingShape shape;

  /// Replaces the message and retry button for some failures.
  final Widget? Function(BuildContext context, LoadFailure<T> state)? failed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadCubit<T>, LoadState<T>>(
      builder: (context, state) => switch (state) {
        LoadInProgress<T>() => LoadingPlaceholder(shape: shape),
        LoadSuccess<T>(:final data) => builder(context, data),
        LoadFailure<T>() =>
          failed?.call(context, state) ??
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      context.l10n.pharmacistMessage(state.failure),
                      textAlign: TextAlign.center,
                      style: Styles.smallParagraphRegular.copyWith(
                        color: context.colors.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.read<LoadCubit<T>>().load(),
                      child: Text(context.l10n.retry),
                    ),
                  ],
                ),
              ),
      },
    );
  }
}
