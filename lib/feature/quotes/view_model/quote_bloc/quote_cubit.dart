import 'package:demo/feature/quotes/data/model/quote.dart';
import 'package:demo/feature/quotes/data/model/repository/quote_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'quote_state.dart';

class QuoteCubit  extends Cubit<QuoteState>{
  final QuoteRepository quoteRepository;
  QuoteCubit(this.quoteRepository):super(InitialState());

  Future<void> loadQuotes() async {
    try {
      emit(LoadingState());

      //load
      List<Quote> quotes = await quoteRepository.loadQuotes();

      emit(SuccessState(quotes));

    } catch (e) {
      emit(FailureState(e.toString()));
    }
  }
}