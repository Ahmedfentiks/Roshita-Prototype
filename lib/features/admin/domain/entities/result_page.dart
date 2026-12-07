import 'package:equatable/equatable.dart';

/// One page of a list the server pages.
class ResultPage<T> extends Equatable {
  const ResultPage({required this.items, required this.hasMore});

  final List<T> items;

  /// Whether a next page is worth asking for.
  final bool hasMore;

  @override
  List<Object?> get props => [items, hasMore];
}
