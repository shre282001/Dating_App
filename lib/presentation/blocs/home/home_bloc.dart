import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/usecases/get_users_usecase.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUsersUseCase getUsersUseCase;

  HomeBloc({required this.getUsersUseCase}) : super(HomeInitial()) {
    on<LoadUsersEvent>(_onLoad);
    on<RefreshUsersEvent>(_onRefresh);
    on<SwipeNextUserEvent>(_onSwipe);
  }

  Future<void> _onLoad(LoadUsersEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final users = await getUsersUseCase();
      emit(HomeLoaded(users: users, currentIndex: 0));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  Future<void> _onRefresh(RefreshUsersEvent event, Emitter<HomeState> emit) async {
    if (state is HomeLoaded) {
      emit((state as HomeLoaded).copyWith(isRefreshing: true));
    }
    try {
      final users = await getUsersUseCase();
      emit(HomeLoaded(users: users, currentIndex: 0));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  void _onSwipe(SwipeNextUserEvent event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final current = state as HomeLoaded;
      final nextIndex = current.currentIndex + 1;
      if (nextIndex < current.users.length) {
        emit(current.copyWith(currentIndex: nextIndex));
      } else {
        add(LoadUsersEvent());
      }
    }
  }
}
