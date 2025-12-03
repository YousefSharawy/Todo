abstract class QuoteStates {}
 class QuoteInitState implements QuoteStates {}
 class GetQuoteSuccss implements QuoteStates {}
 class GetQuoteLoading implements QuoteStates {}
 class GetQuoteError implements QuoteStates {
  String message ; 
  GetQuoteError(this.message);
 }
