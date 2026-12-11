import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FavoritesApp());
}

class FavoritesApp extends StatelessWidget {
  const FavoritesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المفضلة - AR 25',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: FavoritesScreen(),
      ),
    );
  }
}

class FavoriteItem {
  final String title;
  final String location;
  final double rating;
  final String imageUrl;
  bool isFavorite;

  FavoriteItem({
    required this.title,
    required this.location,
    required this.rating,
    required this.imageUrl,
    this.isFavorite = true,
  });
}

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // التبويب المختار (0: الوجهات، 1: الرحلات)
  int _selectedTab = 0;

  // قائمة الوجهات المحفوظة
  final List<FavoriteItem> _destinations = [
    FavoriteItem(
      title: 'معبد الكرنك',
      location: 'الأقصر، صعيد مصر',
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=300&q=80',
    ),
    FavoriteItem(
      title: 'واحة سيوة',
      location: 'الصحراء الغربية',
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1539650116574-8efeb43e2750?auto=format&fit=crop&w=300&q=80',
    ),
  ];

  // قائمة الرحلات المحفوظة (عند التبديل لتبويب الرحلات)
  final List<FavoriteItem> _trips = [
    FavoriteItem(
      title: 'رحلة فلوكة نيلية في أسوان',
      location: 'أسوان، النيل',
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1539650116574-8efeb43e2750?auto=format&fit=crop&w=300&q=80',
    ),
  ];

  static const Color goldColor = Color(0xFFD4AF37);
  static const Color itemCardBg = Color(0xFF1E222B);
  static const Color itemBorderColor = Color(0xFF2A2F3A);

  void _toggleFavorite(FavoriteItem item) {
    setState(() {
      item.isFavorite = !item.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentList = _selectedTab == 0 ? _destinations : _trips;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              children: [
                // 1. الجزء العلوي (العنوان والوصف + زر حالة فارغة)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      tooltip: 'رجوع',
                      onPressed: () => Navigator.of(context).maybePop(),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 36,
                      ),
                      icon: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 18,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF222731),
                        shape: const CircleBorder(
                          side: BorderSide(color: Color(0xFF323846)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // العنوان الرئيسي والفرعي
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'المفضلة',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'الأماكن والرحلات المحفوظة في مصر',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8B92A2),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تمت محاكاة تفاعل حالة فارغة'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.only(top: 6, left: 6),
                        child: Text(
                          'حالة فارغة',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF8B92A2),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // 2. شريط التبويبات (الوجهات (2) / الرحلات (1))
                Container(
                  height: 50,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E222B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF2A2F3A),
                      width: 0.8,
                    ),
                  ),
                  child: Row(
                    children: [
                      // تبويب الوجهات
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedTab = 0),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedTab == 0
                                  ? goldColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'الوجهات (${_destinations.length})',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: _selectedTab == 0
                                    ? const Color(0xFF161920)
                                    : const Color(0xFF8B92A2),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // تبويب الرحلات
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedTab = 1),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedTab == 1
                                  ? goldColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'الرحلات (${_trips.length})',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: _selectedTab == 1
                                    ? const Color(0xFF161920)
                                    : const Color(0xFF8B92A2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 3. قائمة العناصر المفضلة
                if (currentList.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 80),
                    child: Center(
                      child: Text(
                        'لا توجد عناصر محفوظة حالياً',
                        style: TextStyle(color: Color(0xFF8B92A2)),
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: currentList.length,
                    itemBuilder: (context, index) {
                      final item = currentList[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: itemCardBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: itemBorderColor, width: 1),
                        ),
                        child: Row(
                          children: [
                            // زر القلب في أقصى اليمين (داخل دائرة داكنة)
                            GestureDetector(
                              onTap: () => _toggleFavorite(item),
                              child: Container(
                                width: 38,
                                height: 38,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF161920),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  item.isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: item.isFavorite
                                      ? goldColor
                                      : const Color(0xFF8B92A2),
                                  size: 18,
                                ),
                              ),
                            ),

                            const SizedBox(width: 14),

                            // النصوص في المنتصف (العنوان، الموقع، التقييم)
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    item.location,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: Color(0xFF8B92A2),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: goldColor,
                                        size: 14,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        item.rating.toString(),
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.bold,
                                          color: goldColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 12),

                            // الصورة المصغرة في أقصى اليسار
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFF2A2F3A),
                                  width: 0.8,
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Image.network(
                                item.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.image,
                                  color: Color(0xFF2A2F3A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
