import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/feature/quotes/domain/repositories/quote_local_repository.dart';

import '../../../../core/error/failure.dart';
import '../enities/quote_enity.dart';
@lazySingleton
class DisplayRandomQuote {
  final QuoteLocalRepository localRepository;
  DisplayRandomQuote(this.localRepository);

  Future<Either<Failure, QuoteEnity>> call() =>
      localRepository.getRandomQuote();
}
