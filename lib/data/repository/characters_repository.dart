import '../web_services/characters_web_services.dart';

import '../models/character.dart';
import '../web_services/quote_web_services.dart';

class CharactersRepository {
  final CharactersWebServices charactersWebServices;
  final QuoteWebServices quoteWebServices = QuoteWebServices();

  CharactersRepository(this.charactersWebServices);

  Future<List<Character>> getAllCharacters() async {
    final characters = await charactersWebServices.getAllCharacters();
    return characters.map((character) => Character.fromJson(character)).toList();
  }
  
  Future<String> getRandomQuote() async {
    final quote = await quoteWebServices.getRandomQuote();
    return quote;
  }
}