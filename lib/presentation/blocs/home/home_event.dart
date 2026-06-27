part of 'home_bloc.dart';

abstract class HomeEvent {}

class LoadUsersEvent extends HomeEvent {}

class RefreshUsersEvent extends HomeEvent {}

class SwipeNextUserEvent extends HomeEvent {
  final bool liked;
  SwipeNextUserEvent({required this.liked});
}
