import 'package:demo/feature/quotes/data/model/quote.dart';

abstract class QuoteState {}

class InitialState extends QuoteState{}

class LoadingState extends QuoteState{}

class SuccessState extends QuoteState{
  List<Quote> quotes;

  SuccessState(this.quotes);
}

class FailureState extends QuoteState{
  String errorMsg;
  FailureState(this.errorMsg);
}

