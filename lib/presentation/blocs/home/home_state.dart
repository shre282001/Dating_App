part of 'home_bloc.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<UserEntity> users;
  final int currentIndex;
  final bool isRefreshing;

  HomeLoaded({
    required this.users,
    required this.currentIndex,
    this.isRefreshing = false,
  });

  HomeLoaded copyWith({
    List<UserEntity>? users,
    int? currentIndex,
    bool? isRefreshing,
  }) {
    return HomeLoaded(
      users: users ?? this.users,
      currentIndex: currentIndex ?? this.currentIndex,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  UserEntity? get currentUser =>
      currentIndex < users.length ? users[currentIndex] : null;
}

class HomeError extends HomeState {
  final String message;
  HomeError({required this.message});
}
