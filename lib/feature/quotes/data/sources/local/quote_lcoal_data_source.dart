import 'package:todo/feature/quotes/data/models/quote_model.dart';

abstract class QuoteLcoalDataSource {
  Future <QuoteModel> getRandomQuote ();
}