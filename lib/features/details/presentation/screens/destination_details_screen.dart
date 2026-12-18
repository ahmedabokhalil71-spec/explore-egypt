import 'dart:math' as math;

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_directions_screen.dart';
import 'package:explore_egypt/features/payment/presentation/screens/payment_methods_screen.dart';
import 'package:explore_egypt/features/video/presentation/screens/video_library_screen.dart';
import 'package:latlong2/latlong.dart';
import 'package:explore_egypt/features/details/presentation/screens/all_photo.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DestinationDetailsScreen extends StatefulWidget {
  final String? title;
  final String? location;
  final String? category;
  final String? rating;
  final String? imageUrl;
  final String? destinationId;
  final String? description;
  final String? openingHours;
  final String? entryFee;
  final String? bestSeason;
  final String? visitDuration;
  final bool isKarnak;

  const DestinationDetailsScreen({
    super.key,
    this.title,
    this.location,
    this.category,
    this.rating,
    this.imageUrl,
    this.destinationId,
    this.description,
    this.openingHours,
    this.entryFee,
    this.bestSeason,
    this.visitDuration,
    this.isKarnak = false,
  });

  @override
  State<DestinationDetailsScreen> createState() =>
      _DestinationDetailsScreenState();
}

class KarnakDetailsScreen extends DestinationDetailsScreen {
  const KarnakDetailsScreen({super.key})
    : super(destinationId: 'karnak', isKarnak: true);
}

class _DestinationDetailsScreenState extends State<DestinationDetailsScreen> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final heroHeight = math.min(340.0, math.max(190.0, size.height * 0.38));
    final title = widget.title ?? l10n.destKarnakTitle;
    final imageUrl =
        widget.imageUrl ??
        'https://images.unsplash.com/photo-1568322445389-f64ac2515020?q=80&w=1000&auto=format&fit=crop';
    final galleryItems = galleryItemsForDestination(
      destinationId: widget.destinationId ?? 'egypt',
      destinationTitle: title,
      coverImageUrl: imageUrl,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHero(
                          context,
                          l10n,
                          heroHeight,
                          photoCount: galleryItems.length,
                          onPhotoTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => PhotoGalleryScreen(
                                  destinationTitle: title,
                                  galleryItems: galleryItems,
                                ),
                              ),
                            );
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: _buildDetails(
                            context,
                            l10n,
                            isKarnak: widget.isKarnak,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SafeArea(top: false, child: _buildActions(context, l10n)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHero(
    BuildContext context,
    AppLocalizations l10n,
    double height, {
    required int photoCount,
    required VoidCallback onPhotoTap,
  }) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            widget.imageUrl ?? 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?q=80&w=1000&auto=format&fit=crop',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => ColoredBox(
              color: AppColors.surfaceElevated,
              child: Icon(
                Icons.image_not_supported_outlined,
                color: AppColors.primary,
                size: 40.sp,
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background.withValues(alpha: 0.35),
                  Colors.transparent,
                  AppColors.background.withValues(alpha: 0.8),
                  AppColors.background,
                ],
                stops: const [0, 0.42, 0.82, 1],
              ),
            ),
          ),
          PositionedDirectional(
            top: 8,
            start: 16,
            end: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _CircleButton(
                  tooltip: l10n.backButton,
                  icon: Icons.arrow_back,
                  color: AppColors.textPrimary,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                _CircleButton(
                  tooltip: l10n.favoriteButton,
                  icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: AppColors.primary,
                  onPressed: () => setState(() => _isFavorite = !_isFavorite),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            bottom: 14,
            end: 16,
            child: Material(
              color: AppColors.surface.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(10.r),
              child: InkWell(
                onTap: onPhotoTap,
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        color: AppColors.primary,
                        size: 15.sp,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        l10n.destinationPhotoCount(photoCount),
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetails(
    BuildContext context,
    AppLocalizations l10n, {
    required bool isKarnak,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (widget.category != null || isKarnak)
              Expanded(
                child: Text(
                  widget.category ?? l10n.destinationHistoricalSite,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            Icon(Icons.star_rounded, color: AppColors.primary, size: 18.sp),
            SizedBox(width: 4.w),
            Text(
              widget.rating ?? '4.9',
              style: textTheme.labelLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 4.w),
            if (isKarnak)
              Text(
                l10n.destinationReviewsCount(2480),
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          widget.title ?? l10n.destKarnakTitle,
          style: textTheme.headlineSmall?.copyWith(
            color: AppColors.textPrimary,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 6.h),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: AppColors.primary,
              size: 16.sp,
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                widget.location ?? l10n.destKarnakLocation,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 22.h),
        Text(
          l10n.destinationAbout,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          isKarnak
              ? l10n.destinationKarnakDescription
              : widget.description ?? l10n.destinationGenericDescription,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            fontSize: 13.5.sp,
            height: 1.65,
          ),
        ),
        SizedBox(height: 22.h),
        Text(
          l10n.destinationBasicInformation,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 10.w) / 2;
            final varies = l10n.destinationInformationVaries;
            return Wrap(
              spacing: 10.w,
              runSpacing: 10.h,
              children: [
                _InfoCard(
                  width: cardWidth,
                  title: l10n.destinationOpeningHours,
                  value:
                      widget.openingHours ??
                      (isKarnak ? l10n.destinationOpeningHoursValue : varies),
                ),
                _InfoCard(
                  width: cardWidth,
                  title: l10n.destinationEntryFee,
                  value:
                      widget.entryFee ??
                      (isKarnak ? l10n.destinationEntryFeeValue : varies),
                ),
                _InfoCard(
                  width: cardWidth,
                  title: l10n.destinationBestSeason,
                  value:
                      widget.bestSeason ??
                      (isKarnak ? l10n.destinationBestSeasonValue : varies),
                ),
                _InfoCard(
                  width: cardWidth,
                  title: l10n.destinationVisitDuration,
                  value:
                      widget.visitDuration ??
                      (isKarnak ? l10n.destinationVisitDurationValue : varies),
                ),
              ],
            );
          },
        ),
        SizedBox(height: 24.h),
      ],
    );
  }

  Widget _buildActions(BuildContext context, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => MapDirectionsScreen(
                      destinationTitle: widget.title ?? '',
                      destinationLatLng: (widget.title ?? '').contains('الكرنك')
                          ? const LatLng(25.7188, 32.6573)
                          : const LatLng(29.9792, 31.1342),
                    ),
                  ),
                );
              },
              icon: Icon(
                Icons.map_outlined,
                color: AppColors.primary,
                size: 18.sp,
              ),
              label: Text(
                l10n.destinationShowOnMap,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.surface,
                side: BorderSide(color: AppColors.border),
                padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 6,
            child: ElevatedButton(
              onPressed: () => _showTripPlanSheet(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.black,
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child: Text(
                l10n.destinationPlanTrip,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTripPlanSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'خطة الرحلة • ${widget.title}',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                '${widget.location} • جولة سياحية متكاملة مع مرشد معتمد وتذاكر الدخول',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5.sp,
                ),
              ),
              SizedBox(height: 16.h),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => VideoLibraryScreen(
                        initialFilterQuery:
                            (widget.title ?? '').contains('الكرنك')
                            ? 'الكرنك'
                            : null,
                      ),
                    ),
                  );
                },
                icon: Icon(Icons.play_circle_outline, color: AppColors.primary),
                label: Text(
                  'مشاهدة فيديو المعلم',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.primary),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const PaymentMethodsScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'احجز وادفع الآن',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14.5.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircleButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _CircleButton({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0.92),
      shape: CircleBorder(side: BorderSide(color: AppColors.border)),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: 20.sp),
        constraints: const BoxConstraints.tightFor(width: 42, height: 42),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final double width;
  final String title;
  final String value;

  const _InfoCard({
    required this.width,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 11.5.sp),
          ),
          SizedBox(height: 5.h),
          Text(
            value,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
