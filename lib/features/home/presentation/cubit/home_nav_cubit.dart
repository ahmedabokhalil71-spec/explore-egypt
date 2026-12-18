import 'package:flutter_bloc/flutter_bloc.dart';

class HomeNavState {
  final int currentIndex;
  final Set<int> visitedTabs;

  const HomeNavState({
    this.currentIndex = 0,
    this.visitedTabs = const {0},
  });
}

class HomeNavCubit extends Cubit<HomeNavState> {
  HomeNavCubit() : super(const HomeNavState());

  void changeTab(int index) {
    if (index == state.currentIndex) return;
    emit(
      HomeNavState(
        currentIndex: index,
        visitedTabs: {...state.visitedTabs, index},
      ),
    );
  }
}
