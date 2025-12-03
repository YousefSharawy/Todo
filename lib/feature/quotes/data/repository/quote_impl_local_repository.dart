import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/quotes/data/mappers/quote_mapper.dart';
import 'package:todo/feature/quotes/data/sources/local/quote_lcoal_data_source.dart';
import 'package:todo/feature/quotes/domain/enities/quote_enity.dart';
import 'package:todo/feature/quotes/domain/repositories/quote_local_repository.dart';

@LazySingleton(as: QuoteLocalRepository)
class QuoteImplLocalRepository implements QuoteLocalRepository {
  final QuoteLcoalDataSource dataSource;
  QuoteImplLocalRepository(this.dataSource);

  @override
  Future<Either<Failure, QuoteEnity>> getRandomQuote() async {
    try {
      final response = await dataSource.getRandomQuote();
      return Right(response.toEntitiy());
    } on LocalException catch (e) {
      return Left(Failure(e.message));
    }
  }
}
