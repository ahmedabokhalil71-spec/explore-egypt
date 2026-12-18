// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum MapFilterCategory { all, landmarks, museums }

class MapPinData {
  const MapPinData({
    required this.id,
    required this.shortLabelAr,
    required this.shortLabelEn,
    required this.titleAr,
    required this.titleEn,
    required this.distanceCityAr,
    required this.distanceCityEn,
    required this.categoryLabelAr,
    required this.categoryLabelEn,
    required this.rating,
    required this.category,
    required this.icon,
    required this.latLng,
    required this.imagePath,
  });

  final String id;
  final String shortLabelAr;
  final String shortLabelEn;
  final String titleAr;
  final String titleEn;
  final String distanceCityAr;
  final String distanceCityEn;
  final String categoryLabelAr;
  final String categoryLabelEn;
  final double rating;
  final MapFilterCategory category;
  final IconData icon;
  final LatLng latLng;
  final String imagePath;
}

const List<MapPinData> kMapPins = [
  MapPinData(
    id: 'giza_pyramids',
    shortLabelAr: 'Ø£Ù‡Ø±Ø§Ù…Ø§Øª Ø§Ù„Ø¬ÙŠØ²Ø©',
    shortLabelEn: 'Giza Pyramids',
    titleAr: 'Ø§Ù„Ø£Ù‡Ø±Ø§Ù…Ø§Øª Ø§Ù„Ø¹Ø¸ÙŠÙ…Ø© ÙˆØ£Ø¨Ùˆ Ø§Ù„Ù‡ÙˆÙ„',
    titleEn: 'Great Pyramids & Sphinx',
    distanceCityAr: 'Ø¹Ù„Ù‰ Ø¨Ø¹Ø¯ 12 ÙƒÙ… â€¢ Ø§Ù„Ø¬ÙŠØ²Ø©',
    distanceCityEn: '12 km away â€¢ Giza',
    categoryLabelAr: 'Ù…ÙˆÙ‚Ø¹ ØªØ§Ø±ÙŠØ®ÙŠ',
    categoryLabelEn: 'Historical Site',
    rating: 4.9,
    category: MapFilterCategory.landmarks,
    icon: Icons.account_balance_outlined,
    latLng: LatLng(29.9792, 31.1342),
    imagePath: AppImages.pyramids,
  ),
  MapPinData(
    id: 'egyptian_museum',
    shortLabelAr: 'Ø§Ù„Ù…ØªØ­Ù Ø§Ù„Ù…ØµØ±ÙŠ',
    shortLabelEn: 'Egyptian Museum',
    titleAr: 'Ø§Ù„Ù…ØªØ­Ù Ø§Ù„Ù…ØµØ±ÙŠ Ø¨Ø§Ù„ØªØ­Ø±ÙŠØ±',
    titleEn: 'The Egyptian Museum',
    distanceCityAr: 'Ø¹Ù„Ù‰ Ø¨Ø¹Ø¯ 3.5 ÙƒÙ… â€¢ Ø§Ù„Ù‚Ø§Ù‡Ø±Ø©',
    distanceCityEn: '3.5 km away â€¢ Cairo',
    categoryLabelAr: 'Ù…ØªØ­Ù Ø£Ø«Ø±ÙŠ',
    categoryLabelEn: 'Archaeological Museum',
    rating: 4.8,
    category: MapFilterCategory.museums,
    icon: Icons.museum_outlined,
    latLng: LatLng(30.0478, 31.2336),
    imagePath: AppImages.museum,
  ),
  MapPinData(
    id: 'cairo_citadel',
    shortLabelAr: 'Ù‚Ù„Ø¹Ø© Ø§Ù„Ù‚Ø§Ù‡Ø±Ø©',
    shortLabelEn: 'Cairo Citadel',
    titleAr: 'Ù‚Ù„Ø¹Ø© ØµÙ„Ø§Ø­ Ø§Ù„Ø¯ÙŠÙ† Ø§Ù„Ø£ÙŠÙˆØ¨ÙŠ',
    titleEn: 'Citadel of Saladin',
    distanceCityAr: 'Ø¹Ù„Ù‰ Ø¨Ø¹Ø¯ 6 ÙƒÙ… â€¢ Ø§Ù„Ù‚Ø§Ù‡Ø±Ø©',
    distanceCityEn: '6 km away â€¢ Cairo',
    categoryLabelAr: 'Ù…Ø¹Ù„Ù… ØªØ§Ø±ÙŠØ®ÙŠ',
    categoryLabelEn: 'Historical Landmark',
    rating: 4.7,
    category: MapFilterCategory.landmarks,
    icon: Icons.fort_outlined,
    latLng: LatLng(30.0299, 31.2615),
    imagePath: AppImages.cairo,
  ),
];
