import 'package:equatable/equatable.dart';

abstract class CafeDetailEvent extends Equatable {
  const CafeDetailEvent();

  @override
  List<Object?> get props => [];
}

class FetchCafeDetail extends CafeDetailEvent {
  final int cafeId;

  const FetchCafeDetail(this.cafeId);

  @override
  List<Object?> get props => [cafeId];
}
