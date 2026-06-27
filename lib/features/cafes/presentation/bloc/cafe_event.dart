import 'package:equatable/equatable.dart';

abstract class CafeEvent extends Equatable {
  const CafeEvent();

  @override
  List<Object?> get props => [];
}

class FetchCafes extends CafeEvent {
  final String category;

  const FetchCafes({this.category = 'Semua'});

  @override
  List<Object?> get props => [category];
}
