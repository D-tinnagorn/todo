import 'package:dartz/dartz.dart';

extension EitherX<L, R> on Either<L, R> {
  R get rightOrThrow => fold((l) => throw Exception(l), (r) => r);
}
