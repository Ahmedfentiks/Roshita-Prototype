import 'package:roshita/core/widgets/loading_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roshita/core/errors/failure_messages.dart';
import 'package:roshita/core/manager/load/load_cubit.dart';
import 'package:roshita/core/utils/context_extensions.dart';

/// Renders the loading, error and data states of a [LoadCubit].
class LoadStateView<T> extends StatelessWidget {
  const LoadStateView({
    super.key,
    required this.builder,
    this.shape = LoadingShape.list,
  });

  final Widget Function(BuildContext context, T data) builder;

  /// The layout of [builder]'s content, for the placeholder.
  final LoadingShape shape;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadCubit<T>, LoadState<T>>(
      builder: (context, state) => switch (state) {
        LoadInProgress<T>() => LoadingPlaceholder(shape: shape),
        LoadFailure<T>(:final failure) => Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.describe(failure),
                  textAlign: TextAlign.center,
                ),
                TextButton(
                  onPressed: () => context.read<LoadCubit<T>>().load(),
                  child: Text(context.l10n.retry),
                ),
              ],
            ),
          ),
        ),
        LoadSuccess<T>(:final data) => builder(context, data),
      },
    );
  }
}
