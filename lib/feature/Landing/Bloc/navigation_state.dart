part of 'navigation_bloc.dart';

class NavigationState extends Equatable {
  const NavigationState({required this.tabIndex});
  final int tabIndex;
  @override
  List<Object?> get props => [tabIndex];
}

class NavigationTabIndexState extends NavigationState {
  const NavigationTabIndexState({required super.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}
