import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_search_cubit_state.dart';

@injectable
class PokemonSearchCubitCubit extends Cubit<PokemonSearchCubitState> {
  PokemonSearchCubitCubit(this._pokemonRepository)
    : super(const PokemonSearchCubitState.initial());

  final PokemonRepository _pokemonRepository;

  Future<void> loadInitialPokemon() async {
    emit(const PokemonSearchCubitState.loading());
    final results = await _pokemonRepository.searchPokemon('');

    results.fold(
      (results) {
        if (results.isEmpty) {
          emit(const PokemonSearchCubitState.empty());
          return;
        }
        emit(PokemonSearchCubitState.success(query: '', results: results));
      },
      (failure) => emit(
        PokemonSearchCubitState.failure(message: failure.message),
      ),
    );
  }

  Future<void> searchPokemon(String query) async {
    emit(const PokemonSearchCubitState.loading());
    final results = await _pokemonRepository.searchPokemon(query);

    results.fold(
      (results) {
        if (results.isEmpty) {
          emit(const PokemonSearchCubitState.empty());
          return;
        }
        emit(PokemonSearchCubitState.success(query: query, results: results));
      },
      (failure) => emit(
        PokemonSearchCubitState.failure(message: failure.message),
      ),
    );
  }
}
