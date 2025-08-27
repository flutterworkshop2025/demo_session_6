import 'dart:developer';

import 'package:demo/utils/api/api_consumer.dart';

class QuoteService {
  final ApiConsumer apiConsumer;

  QuoteService(this.apiConsumer);

  Future<List<  dynamic>> loadQuotes() async {
    try {
      final response = await apiConsumer.get("https://zenquotes.io/api/quotes");
      return response;
    } catch (e) {
      log('Error in QuoteService: $e');
      return [];
    }
    final response = await apiConsumer.get("https://zenquotes.io/api/quotes");
    return response;
  }
}