import 'package:equatable/equatable.dart';
import '../../../data/models/cafe_detail_model.dart';
import '../../../data/models/cafe_menu_model.dart';

abstract class CafeDetailState extends Equatable {
  const CafeDetailState();

  @override
  List<Object?> get props => [];
}

class CafeDetailInitial extends CafeDetailState {}

class CafeDetailLoading extends CafeDetailState {}

class CafeDetailLoaded extends CafeDetailState {
  final CafeDetail detail;
  final List<CafeMenu> menus;

  const CafeDetailLoaded({required this.detail, required this.menus});

  @override
  List<Object?> get props => [detail, menus];
}

class CafeDetailError extends CafeDetailState {
  final String message;

  const CafeDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
