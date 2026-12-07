import 'package:roshita/core/widgets/app_icon.dart';

class AppNavigationItem<T> {
  const AppNavigationItem({
    required this.value,
    required this.icon,
    required this.label,
  });

  final T value;
  final AppIconData icon;
  final String label;
}
