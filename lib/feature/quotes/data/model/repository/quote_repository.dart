import 'dart:developer';

import 'package:demo/feature/quotes/data/model/quote.dart';
import 'package:demo/feature/quotes/data/model/service/quote_service.dart';

class QuoteRepository {
  final QuoteService quoteService;

  QuoteRepository(this.quoteService);

  Future<List<Quote>> loadQuotes() async {
    try {
      log('Response: Loading quotes...');
      final response = await quoteService.loadQuotes();

      log('Response: $response');

      final res =
          (response)
              .map((q ) => Quote.fromJson(q as Map<String ,dynamic>))
              .toList();
      return res;
    } catch (e) {
      log('Error in QuoteRepository: $e');
      return [];
    }
  }
}
