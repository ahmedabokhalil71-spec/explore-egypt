// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_canvas_view.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_destination_preview_card.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_top_overlay.dart';
import 'package:explore_egypt/features/map/presentation/widget/map_zoom_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned.fill(child: MapCanvasView()),
          PositionedDirectional(
            top: 12.h,
            start: 16.w,
            end: 16.w,
            child: const MapTopOverlay(),
          ),
          PositionedDirectional(
            end: 16.w,
            bottom: 132.h,
            child: const MapZoomControls(),
          ),
          PositionedDirectional(
            start: 16.w,
            end: 16.w,
            bottom: 16.h,
            child: const MapDestinationPreviewCard(),
          ),
        ],
      ),
    );
  }
}
