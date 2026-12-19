import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _brown = Color(0xFF4A3525);
  static const _orange = Color(0xFFC86428);
  static const _muted = Color(0xFF8A8178);
  static const _categories = <(String, IconData)>[
    ('الكتب', Icons.auto_stories_rounded),
    ('العلوم', Icons.science_outlined),
    ('الأدب', Icons.draw_outlined),
    ('التاريخ', Icons.account_balance_outlined),
    ('الروايات', Icons.menu_book_rounded),
  ];
  static const _books =
      <({String title, String author, String rating, IconData icon, Color color})>[
    (
      title: 'قواعد العشق الأربعون',
      author: 'إليف شافاق',
      rating: '4.8',
      icon: Icons.spa_rounded,
      color: Color(0xFFB9684C),
    ),
    (
      title: 'موت سرير',
      author: 'أحمد خالد توفيق',
      rating: '4.6',
      icon: Icons.nights_stay_rounded,
      color: Color(0xFF53677D),
    ),
    (
      title: 'عالم صوفي',
      author: 'جوستاين غاردر',
      rating: '4.9',
      icon: Icons.public_rounded,
      color: Color(0xFF63806D),
    ),
  ];

  final _searchController = TextEditingController();
  String _selectedCategory = 'الكتب';
  int _selectedNavigation = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF9EC),
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/background2.jpg', fit: BoxFit.cover),
            // A subtle veil keeps text readable while showing the logo and books.
            Container(color: const Color(0x33FFF9EC)),
            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 760),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.18,
                              ),
                              _buildWelcomeHeader(),
                              const SizedBox(height: 22),
                              _buildSearchBar(),
                              const SizedBox(height: 28),
                              _buildSectionHeader('التصنيفات'),
                              const SizedBox(height: 14),
                              _buildCategories(),
                              const SizedBox(height: 28),
                              _buildSectionHeader('كتب مقترحة لك'),
                              const SizedBox(height: 14),
                              _buildFeaturedBooks(),
                              const SizedBox(height: 28),
                              _buildSectionHeader('آخر الطلبات / كتبي'),
                              const SizedBox(height: 14),
                              _buildRequests(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  _buildBottomNavigation(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'مرحباً، أحمد',
                style: TextStyle(
                  color: _brown,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text('قارئ متميز', style: TextStyle(color: _muted, fontSize: 13)),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'الإشعارات',
              onPressed: () => _showMessage('لا توجد إشعارات جديدة'),
              icon: const Icon(Icons.notifications_none_rounded, size: 26),
              color: _brown,
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: _orange,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFFF9EC), width: 1.5),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
        const CircleAvatar(
          radius: 22,
          backgroundColor: Color(0xFFF0D5BB),
          child: Icon(Icons.person_rounded, color: _orange, size: 26),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _brown.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: _muted, size: 23),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              textAlign: TextAlign.right,
              decoration: const InputDecoration(
                hintText: 'ابحث عن كتاب، مؤلف، أو تصنيف...',
                hintStyle: TextStyle(color: _muted, fontSize: 13),
                border: InputBorder.none,
                isDense: true,
              ),
              onSubmitted: (query) {
                if (query.trim().isNotEmpty) {
                  _showMessage('البحث عن: ${query.trim()}');
                }
              },
            ),
          ),
          IconButton(
            tooltip: 'تصفية البحث',
            onPressed: () => _showMessage('خيارات التصفية قريباً'),
            icon: const Icon(Icons.tune_rounded, color: _brown, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: _brown,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: () => _showMessage('عرض جميع $title'),
          style: TextButton.styleFrom(
            foregroundColor: _orange,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text('عرض الكل', style: TextStyle(fontSize: 12)),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final (label, icon) = _categories[index];
          final selected = _selectedCategory == label;
          return ChoiceChip(
            selected: selected,
            onSelected: (_) => setState(() => _selectedCategory = label),
            avatar: Icon(icon, size: 17, color: selected ? Colors.white : _brown),
            label: Text(label),
            labelStyle: TextStyle(
              color: selected ? Colors.white : _brown,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            backgroundColor: Colors.white.withValues(alpha: 0.95),
            selectedColor: _orange,
            side: BorderSide(
              color: selected ? _orange : const Color(0xFFE7DDD0),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            showCheckmark: false,
            padding: const EdgeInsets.symmetric(horizontal: 8),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedBooks() {
    return SizedBox(
      height: 280,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _books.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final book = _books[index];
          return Container(
            width: 172,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.97),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _brown.withValues(alpha: 0.08),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [book.color, book.color.withValues(alpha: 0.72)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      children: [
                        const Positioned(
                          top: 10,
                          left: 10,
                          child: Icon(Icons.auto_stories_outlined,
                              color: Colors.white54, size: 22),
                        ),
                        Center(
                          child: Icon(book.icon, color: Colors.white, size: 42),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 8,
                          left: 8,
                          child: Text(
                            book.title,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(color: Colors.black26, blurRadius: 4),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _brown,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: _muted, fontSize: 11),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: Color(0xFFE2A23A), size: 16),
                    const SizedBox(width: 2),
                    Text(book.rating,
                        style: const TextStyle(color: _brown, fontSize: 11)),
                    const Spacer(),
                    IconButton(
                      tooltip: 'طلب استعارة ${book.title}',
                      onPressed: () =>
                          _showMessage('تم إرسال طلب استعارة: ${book.title}'),
                      constraints: const BoxConstraints.tightFor(
                        width: 30,
                        height: 30,
                      ),
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.bookmark_add_outlined,
                          color: _orange, size: 19),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRequests() {
    return Column(
      children: [
        _requestCard(
          title: 'فن اللامبالاة',
          author: 'مارك مانسون',
          status: 'مستعار',
          dueDate: 'موعد الإرجاع: ٢٥ يونيو',
          statusColor: const Color(0xFF38845B),
          icon: Icons.menu_book_rounded,
        ),
        const SizedBox(height: 10),
        _requestCard(
          title: 'رحلات في التاريخ',
          author: 'سامي العريفي',
          status: 'قيد الانتظار',
          dueDate: 'تم الطلب: ١٨ يونيو',
          statusColor: _orange,
          icon: Icons.history_edu_rounded,
        ),
      ],
    );
  }

  Widget _requestCard({
    required String title,
    required String author,
    required String status,
    required String dueDate,
    required Color statusColor,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEFE6DA)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E5D6),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: _orange),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: _brown,
                        fontSize: 13,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 3),
                Text(author,
                    style: const TextStyle(color: _muted, fontSize: 11)),
                const SizedBox(height: 5),
                Text(dueDate,
                    style: const TextStyle(color: _muted, fontSize: 10)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    const items = <(String, IconData)>[
      ('الرئيسية', Icons.home_rounded),
      ('البحث', Icons.search_rounded),
      ('طلباتي', Icons.bookmark_border_rounded),
      ('المفضلة', Icons.favorite_border_rounded),
      ('الملف الشخصي', Icons.person_outline_rounded),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        border: const Border(top: BorderSide(color: Color(0xFFEFE6DA))),
        boxShadow: [
          BoxShadow(
            color: _brown.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final (label, icon) = items[index];
          final selected = _selectedNavigation == index;
          return Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() => _selectedNavigation = index);
                if (index != 0) _showMessage('$label قريباً');
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 21, color: selected ? _orange : _muted),
                    const SizedBox(height: 3),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: selected ? _orange : _muted,
                        fontSize: 9,
                        fontWeight:
                            selected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}