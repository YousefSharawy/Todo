import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/quotes/domain/enities/quote_enity.dart';

abstract class QuoteLocalRepository {
  Future<Either<Failure,QuoteEnity>> getRandomQuote();
}