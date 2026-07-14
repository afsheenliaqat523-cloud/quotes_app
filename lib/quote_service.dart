import 'dart:convert';

import 'package:api_quotes_app/quote_model.dart';
import 'package:http/http.dart' as http;

class QuoteService {
  Future<Quote> getRandomQuotes() async{
    final url = Uri.parse('https://zenquotes.io/api/random');
    try{
      final response= await http.get(url);
      if(response.statusCode==200){
        List<dynamic> parsedList=jsonDecode(response.body);
        return Quote.fromJson(parsedList[0]);
      } else {
        throw Exception('Failed to load quote');
      }
    }
    catch (e) {
      throw Exception('Error fetching quote: $e');
      }
  }
}