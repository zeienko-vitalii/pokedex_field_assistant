import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_field_assistant/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_field_assistant/features/pokemon/presentation/cubit/pokemon_detail_state.dart';

@injectable
class PokemonDetailCubit extends Cubit<PokemonDetailState> {
  PokemonDetailCubit(this._repository)
    : super(const PokemonDetailState.initial());

  final PokemonRepository _repository;

  Future<void> loadPokemonDetails(String nameOrId) async {
    emit(const PokemonDetailState.loading());

    final result = await _repository.getPokemonDetails(nameOrId);

    result.fold(
      (pokemon) => emit(PokemonDetailState.success(pokemon: pokemon)),
      (failure) => emit(PokemonDetailState.failure(message: failure.message)),
    );
  }
}
