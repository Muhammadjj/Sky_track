part of 'navigation_bloc.dart';

class NavigationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TabIndexEvent extends NavigationEvent {
  TabIndexEvent({required this.tabIndex});
  final int tabIndex;

  @override
  List<Object?> get props => [tabIndex];
}
