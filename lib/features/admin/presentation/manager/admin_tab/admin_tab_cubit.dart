import 'package:flutter_bloc/flutter_bloc.dart';
part 'admin_tab_state.dart';

class AdminTabCubit extends Cubit<AdminTab> {
  AdminTabCubit() : super(AdminTab.dashboard);

  void navigate(AdminTab tab) => emit(tab);
}
