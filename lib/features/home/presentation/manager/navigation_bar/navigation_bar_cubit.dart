import 'package:flutter_bloc/flutter_bloc.dart';
part 'navigation_bar_state.dart';

class NavigationBarCubit extends Cubit<HomeTab> {
  NavigationBarCubit([super.initialTab = HomeTab.home]);

  void navigate(HomeTab tab) => emit(tab);
}
