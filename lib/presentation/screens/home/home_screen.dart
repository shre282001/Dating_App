import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../injection_container.dart';
import '../../blocs/home/home_bloc.dart';
import '../../widgets/home/profile_card.dart';
import '../../widgets/home/home_app_bar.dart';
import '../../widgets/common/loading_card.dart';
import '../../widgets/common/error_widget.dart';
import '../profile/profile_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeBloc>()..add(LoadUsersEvent()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const HomeAppBar(),
            Expanded(
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return const LoadingCard();
                  }
                  if (state is HomeError) {
                    return AppErrorWidget(
                      message: state.message,
                      onRetry: () => context.read<HomeBloc>().add(LoadUsersEvent()),
                    );
                  }
                  if (state is HomeLoaded) {
                    final user = state.currentUser;
                    if (user == null) return const SizedBox.shrink();
                    return _CardStack(user: user, state: state);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardStack extends StatefulWidget {
  final UserEntity user;
  final HomeLoaded state;

  const _CardStack({required this.user, required this.state});

  @override
  State<_CardStack> createState() => _CardStackState();
}

class _CardStackState extends State<_CardStack> with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  double _dragX = 0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _slideAnimation = Tween<Offset>(begin: Offset.zero, end: const Offset(1.5, 0))
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _onHorizontalDragUpdate(DragUpdateDetails d) {
    setState(() {
      _isDragging = true;
      _dragX += d.delta.dx;
    });
  }

  void _onHorizontalDragEnd(DragEndDetails d) {
    if (_dragX.abs() > 80) {
      final liked = _dragX > 0;
      _swipe(liked);
    } else {
      setState(() {
        _dragX = 0;
        _isDragging = false;
      });
    }
  }

  void _swipe(bool liked) {
    setState(() => _isDragging = false);
    context.read<HomeBloc>().add(SwipeNextUserEvent(liked: liked));
    setState(() => _dragX = 0);
  }

  @override
  Widget build(BuildContext context) {
    final angle = _dragX / 1000;
    final nextUser = widget.state.currentIndex + 1 < widget.state.users.length
        ? widget.state.users[widget.state.currentIndex + 1]
        : null;

    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(RefreshUsersEvent());
        await Future.delayed(const Duration(seconds: 1));
      },
      color: AppColors.primary,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height - 180,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Stack(
              children: [
                // Next card (behind)
                if (nextUser != null)
                  Positioned.fill(
                    child: Transform.scale(
                      scale: 0.95,
                      child: ProfileCard(
                        user: nextUser,
                        onTap: () {},
                        onRose: () {},
                      ),
                    ),
                  ),
                // Current card (front)
                GestureDetector(
                  onHorizontalDragUpdate: _onHorizontalDragUpdate,
                  onHorizontalDragEnd: _onHorizontalDragEnd,
                  child: Transform(
                    transform: Matrix4.identity()
                      ..translate(_dragX, 0)
                      ..rotateZ(angle),
                    alignment: Alignment.bottomCenter,
                    child: Stack(
                      children: [
                        ProfileCard(
                          user: widget.user,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProfileDetailScreen(user: widget.user),
                              ),
                            );
                          },
                          onRose: () {},
                        ),
                        if (_isDragging)
                          Positioned(
                            top: 40,
                            left: _dragX > 0 ? 20 : null,
                            right: _dragX < 0 ? 20 : null,
                            child: _SwipeLabel(liked: _dragX > 0),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeLabel extends StatelessWidget {
  final bool liked;
  const _SwipeLabel({required this.liked});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: liked ? AppColors.primary.withOpacity(0.9) : Colors.grey.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Text(
        liked ? 'LIKE' : 'NOPE',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 22,
          letterSpacing: 2,
        ),
      ),
    );
  }
}
