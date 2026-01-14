import 'package:english_words/english_words.dart';

class AppEntity {
  final WordPair current;
  final List<WordPair> favorites;
  
  AppEntity({required this.current, required this.favorites});
}
