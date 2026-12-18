// import 'package:explore_egypt/core/constants/app_images.dart';
// import 'package:explore_egypt/core/theme/app_colors.dart';
// import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_grid.dart';
// import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_header.dart';
// import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_main_card.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';

// class GalleryItem {
//   final String title;
//   final String imageUrl;

//   const GalleryItem({required this.title, required this.imageUrl});
// }

// List<GalleryItem> galleryItemsForDestination({
//   required String destinationId,
//   required String destinationTitle,
//   required String coverImageUrl,
// }) {
//   final additionalImageUrls = switch (destinationId) {
//     'karnak' => const [
//       AppImages.luxor,
//       AppImages.templeNight,
//       AppImages.pyramids,
//       AppImages.cairo,
//       AppImages.nile,
//     ],
//     'sharm' => const [
//       AppImages.redSea,
//       AppImages.beachSunset,
//       AppImages.resort,
//       AppImages.sharm,
//       AppImages.alexandria,
//     ],
//     'gem' => const [
//       AppImages.museum,
//       AppImages.galleryArt,
//       AppImages.cairo,
//       AppImages.pyramids,
//       AppImages.templeNight,
//     ],
//     'abu_simbel' => const [
//       AppImages.luxor,
//       AppImages.templeNight,
//       AppImages.karnak,
//       AppImages.pyramids,
//       AppImages.nile,
//     ],
//     'nile_felucca' => const [
//       AppImages.nile,
//       AppImages.luxor,
//       AppImages.nature,
//       AppImages.adventure,
//       AppImages.beachSunset,
//     ],
//     'siwa' => const [
//       AppImages.siwa,
//       AppImages.nature,
//       AppImages.adventure,
//       AppImages.beachSunset,
//       AppImages.nile,
//     ],
//     _ => const [
//       AppImages.pyramids,
//       AppImages.cairo,
//       AppImages.nile,
//       AppImages.luxor,
//       AppImages.nature,
//     ],
//   };

//   return [
//     GalleryItem(title: destinationTitle, imageUrl: coverImageUrl),
//     for (final imageUrl in additionalImageUrls)
//       GalleryItem(title: destinationTitle, imageUrl: imageUrl),
//   ];
// }

// class PhotoGalleryScope extends InheritedWidget {
//   final String destinationTitle;
//   final List<GalleryItem> galleryItems;
//   final int selectedIndex;
//   final ValueChanged<int> onSelectIndex;

//   const PhotoGalleryScope({
//     super.key,
//     required this.destinationTitle,
//     required this.galleryItems,
//     required this.selectedIndex,
//     required this.onSelectIndex,
//     required super.child,
//   });

//   GalleryItem get currentItem => galleryItems[selectedIndex];

//   static PhotoGalleryScope of(BuildContext context) {
//     final scope = context
//         .dependOnInheritedWidgetOfExactType<PhotoGalleryScope>();
//     assert(scope != null, 'No PhotoGalleryScope found in context.');
//     return scope!;
//   }

//   PhotoGalleryScope wrap(Widget child) {
//     return PhotoGalleryScope(
//       destinationTitle: destinationTitle,
//       galleryItems: galleryItems,
//       selectedIndex: selectedIndex,
//       onSelectIndex: onSelectIndex,
//       child: child,
//     );
//   }

//   @override
//   bool updateShouldNotify(PhotoGalleryScope oldWidget) {
//     return destinationTitle != oldWidget.destinationTitle ||
//         galleryItems != oldWidget.galleryItems ||
//         selectedIndex != oldWidget.selectedIndex;
//   }
// }

// class PhotoGalleryScreen extends StatefulWidget {
//   final String destinationTitle;
//   final List<GalleryItem> galleryItems;

//   const PhotoGalleryScreen({
//     super.key,
//     required this.destinationTitle,
//     required this.galleryItems,
//   }) : assert(galleryItems.length > 0);

//   @override
//   State<PhotoGalleryScreen> createState() => _PhotoGalleryScreenState();
// }

// class _PhotoGalleryScreenState extends State<PhotoGalleryScreen> {
//   int _selectedIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     return PhotoGalleryScope(
//       destinationTitle: widget.destinationTitle,
//       galleryItems: widget.galleryItems,
//       selectedIndex: _selectedIndex,
//       onSelectIndex: (index) => setState(() => _selectedIndex = index),
//       child: Scaffold(
//         backgroundColor: AppColors.background,
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(maxWidth: 760),
//               child: ListView(
//                 padding: EdgeInsetsDirectional.fromSTEB(20.w, 16.h, 20.w, 20.h),
//                 children: [
//                   const PhotoGalleryHeader(),
//                   Gap(20.h),
//                   const PhotoGalleryMainCard(),
//                   Gap(20.h),
//                   const PhotoGalleryGrid(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_grid.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_header.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_main_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PhotoGalleryScreen extends StatelessWidget {
  const PhotoGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PhotoGalleryHeader(),
              Gap(18.h),
              const PhotoGalleryMainCard(),
              Gap(20.h),
              const PhotoGalleryGrid(),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
