import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/feature/quotes/data/models/quote_model.dart';
import 'package:todo/feature/quotes/data/sources/local/quote_lcoal_data_source.dart';

@LazySingleton(as: QuoteLcoalDataSource)
class QuoteImplLocalDataSource implements QuoteLcoalDataSource {
 final List<String> quotes = [
  'The only way to do great work is to love what you do.',
  'Success is not final, failure is not fatal: It is the courage to continue that counts.',
  'Believe you can and you\'re halfway there.',
  'It does not matter how slowly you go as long as you do not stop.',
  'Hardships often prepare ordinary people for an extraordinary destiny.',
  'The best way to predict the future is to create it.',
  'Your time is limited, don\'t waste it living someone else\'s life.',
  'You miss 100% of the shots you don\'t take.',
  'Whether you think you can, or you think you can\'t - you\'re right.',
  'The only limit to our realization of tomorrow is our doubts of today.',
  'The harder you work for something, the greater you\'ll feel when you achieve it.',
  'Dream it. Wish it. Do it.',
  'Success doesn\'t just find you. You have to go out and get it.',
  'The key to success is to focus on goals, not obstacles.',
  'Success is the sum of small efforts, repeated day in and day out.',
  'Don\'t watch the clock; do what it does. Keep going.',
  'Don\'t stop when you\'re tired. Stop when you\'re done.',
  'It always seems impossible until it\'s done.',
  'Keep your face always toward the sunshine—and shadows will fall behind you.',
  'Everything you can imagine is real.',
  'The future belongs to those who believe in the beauty of their dreams.',
  'Act as if what you do makes a difference. It does.',
  'Success is not how high you have climbed, but how you make a positive difference to the world.',
  'You are never too old to set another goal or to dream a new dream.',
  'In the middle of every difficulty lies opportunity.',
  'Limit your “always” and your “nevers.”',
  'Nothing is impossible, the word itself says “I\'m possible!”',
  'The way to get started is to quit talking and begin doing.',
  'Your limitation—it\'s only your imagination.',
  'Push yourself, because no one else is going to do it for you.',
  'Great things never come from comfort zones.',
  'Dream it. Believe it. Build it.',
  'You don\'t have to be great to start, but you have to start to be great.',
  'Success is the progressive realization of a worthy goal or ideal.',
  'The only way to achieve the impossible is to believe it is possible.',
  'Motivation is what gets you started. Habit is what keeps you going.',
  'The road to success and the road to failure are almost exactly the same.',
  'Opportunities don\'t happen, you create them.',
  'Success usually comes to those who are too busy to be looking for it.',
  'Do not wait to strike till the iron is hot, but make it hot by striking.',
  'You don\'t have to be perfect to be amazing.',
  'The only place where success comes before work is in the dictionary.',
  'Hard work beats talent when talent doesn\'t work hard.',
  'Success is not the key to happiness. Happiness is the key to success.',
  'The secret of getting ahead is getting started.',
  'It always feels impossible until it\'s done.',
  'The only limit to our realization of tomorrow is our doubts of today.',
  'Success isn\'t just about what you accomplish in your life, it\'s about what you inspire others to do.',
  'The only way to do great work is to love what you do.',
];

  @override
  Future<QuoteModel> getRandomQuote() async {
   try{ final random = Random().nextInt(quotes.length);
    return QuoteModel(quoteText: quotes[random]);}
    catch (e){
      throw LocalException(e.toString());
    }
  }
}
