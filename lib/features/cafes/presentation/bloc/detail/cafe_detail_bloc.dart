import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/cafe_repository.dart';
import 'cafe_detail_event.dart';
import 'cafe_detail_state.dart';

class CafeDetailBloc extends Bloc<CafeDetailEvent, CafeDetailState> {
  final CafeRepository cafeRepository;

  CafeDetailBloc({required this.cafeRepository}) : super(CafeDetailInitial()) {
    on<FetchCafeDetail>(_onFetchCafeDetail);
  }

  Future<void> _onFetchCafeDetail(
    FetchCafeDetail event,
    Emitter<CafeDetailState> emit,
  ) async {
    emit(CafeDetailLoading());
    try {
      // Fetch both detail and menus concurrently
      final results = await Future.wait([
        cafeRepository.getCafeDetail(event.cafeId),
        cafeRepository.getCafeMenus(event.cafeId),
      ]);

      final detail = results[0] as dynamic; // Using dynamic because Future.wait returns List<dynamic>
      final menus = results[1] as dynamic;

      emit(CafeDetailLoaded(detail: detail, menus: menus));
    } catch (e) {
      emit(CafeDetailError(e.toString()));
    }
  }
}
