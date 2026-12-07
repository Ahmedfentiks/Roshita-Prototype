import 'package:flutter_bloc/flutter_bloc.dart';
part 'pharmacist_tab_state.dart';

class PharmacistTabCubit extends Cubit<PharmacistTab> {
  PharmacistTabCubit([super.initialTab = PharmacistTab.home]);

  void navigate(PharmacistTab tab) => emit(tab);
}
