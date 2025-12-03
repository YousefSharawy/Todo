import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/feature/quotes/domain/enities/quote_enity.dart';
import 'package:todo/feature/quotes/domain/use_cases/display_random_quote.dart';
import 'package:todo/feature/quotes/representation/cubit/quote_states.dart';

@lazySingleton
class QuoteCubit extends Cubit<QuoteStates> {
  QuoteCubit(this.displayRandomQuote) : super(QuoteInitState());

  final DisplayRandomQuote displayRandomQuote;
  QuoteEnity? quoteEnity;

  Future<void> getRandomQuoteToDisplay() async {
    emit(GetQuoteLoading());
    final result = await displayRandomQuote();
    result.fold((failure) => emit(GetQuoteError(failure.message)), (quote) {
      quoteEnity  = quote ;  
      emit(GetQuoteSuccss());
    });
  }
}
