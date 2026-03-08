import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'navigation_event.dart';
part 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(const NavigationTabIndexState(tabIndex: 0)) {
    on<NavigationEvent>((event, emit) {
      if (event is TabIndexEvent) {
        emit(NavigationTabIndexState(tabIndex: event.tabIndex));
      }
    });
  }
}
