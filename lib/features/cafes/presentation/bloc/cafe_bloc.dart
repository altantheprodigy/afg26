import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/cafe_repository.dart';
import 'cafe_event.dart';
import 'cafe_state.dart';

class CafeBloc extends Bloc<CafeEvent, CafeState> {
  final CafeRepository cafeRepository;

  CafeBloc({required this.cafeRepository}) : super(CafeInitial()) {
    on<FetchCafes>(_onFetchCafes);
  }

  Future<void> _onFetchCafes(
    FetchCafes event,
    Emitter<CafeState> emit,
  ) async {
    emit(CafeLoading());
    try {
      final allCafes = await cafeRepository.getCafes();
      
      // Filter cafes by category if it's not 'Semua'
      final filteredCafes = event.category == 'Semua'
          ? allCafes
          : allCafes.where((cafe) => cafe.category == event.category).toList();

      emit(CafeLoaded(cafes: filteredCafes, currentCategory: event.category));
    } catch (e) {
      emit(CafeError(e.toString()));
    }
  }
}
