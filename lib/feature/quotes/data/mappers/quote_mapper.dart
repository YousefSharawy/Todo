import 'package:todo/feature/quotes/data/models/quote_model.dart';
import 'package:todo/feature/quotes/domain/enities/quote_enity.dart';

extension QuoteMapper on QuoteModel{
  QuoteEnity toEntitiy () =>  QuoteEnity(quoteText: quoteText);
}