import 'package:equatable/equatable.dart';
import '../../data/models/cafe_model.dart';

abstract class CafeState extends Equatable {
  const CafeState();

  @override
  List<Object?> get props => [];
}

class CafeInitial extends CafeState {}

class CafeLoading extends CafeState {}

class CafeLoaded extends CafeState {
  final List<Cafe> cafes;
  final String currentCategory;

  const CafeLoaded({required this.cafes, required this.currentCategory});

  @override
  List<Object?> get props => [cafes, currentCategory];
}

class CafeError extends CafeState {
  final String message;

  const CafeError(this.message);

  @override
  List<Object?> get props => [message];
}
