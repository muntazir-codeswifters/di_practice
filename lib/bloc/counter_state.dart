part of 'counter_bloc.dart';

@immutable
sealed class CounterState {
  final int counter;

  const  CounterState(this.counter);
}

final class CounterInitial extends CounterState {
  const CounterInitial({required int counter}) : super(counter);
}
