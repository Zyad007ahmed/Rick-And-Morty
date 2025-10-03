import 'package:bloc/bloc.dart';
import '../../data/models/character.dart';
import '../../data/repository/characters_repository.dart';
import 'package:meta/meta.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;
  // List<Character> characters =List.empty();

  CharactersCubit(this.charactersRepository) : super(CharactersInitial());

  void getAllCharacters() {
    charactersRepository.getAllCharacters().then((characters) {
      emit(CharactersLoaded(characters));
      // this.characters = characters;
    });
    // return characters;
  }

  void getQuote() {
    charactersRepository.getRandomQuote().then((quote) {
      emit(QuoteLoaded(quote));
    });
  }
}
