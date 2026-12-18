// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/features/explore/presentation/screen/explore_destinations_screen.dart';
import 'package:explore_egypt/features/home/presentation/cubit/home_nav_cubit.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_content_body.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:explore_egypt/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeTabsBody extends StatelessWidget {
  const HomeTabsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeNavCubit, HomeNavState>(
      builder: (context, state) {
        return IndexedStack(
          index: state.currentIndex,
          children: [
            const HomeContentBody(),
            state.visitedTabs.contains(1)
                ? const ExploreDestinationsView()
                : const SizedBox.shrink(),
            state.visitedTabs.contains(2)
                ? const MapScreen()
                : const SizedBox.shrink(),
            state.visitedTabs.contains(3)
                ? const SettingsView()
                : const SizedBox.shrink(),
          ],
        );
      },
    );
  }
}
