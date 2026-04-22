import 'package:bloc/bloc.dart';
import 'package:pokedex_field_assistant/core/logger/loggable.dart';

class CounterCubit extends Cubit<int> with Loggable{
  CounterCubit() : super(0);

  void increment() {
    logger.i('Incrementing counter from $state to ${state + 1}');
    emit(state + 1);
  }
  void decrement() {
    logger.i('Decrementing counter from $state to ${state - 1}');
    emit(state - 1);
  }
}
