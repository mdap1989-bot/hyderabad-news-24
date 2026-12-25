import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'services/morning_digest_service.dart';
import 'services/news_rss_service.dart';

void main() {
  runApp(const HyderabadNews24App());
}

class NewsArticle {
  final int id;
  final String category;
  final bool isBreaking;
  final IconData icon;
  final List<Color> gradient;
  final String title;
  final String source;
  final String timeAgo;
  final String readTime;
  final List<String> paragraphs;
  final String pullQuote;

  const NewsArticle({
    required this.id,
    required this.category,
    required this.isBreaking,
    required this.icon,
    required this.gradient,
    required this.title,
    required this.source,
    required this.timeAgo,
    required this.readTime,
    required this.paragraphs,
    required this.pullQuote,
  });
}

const List<String> kCategories = [
  'Top Stories',
  'Traffic',
  'Sheher',
  'Taleem',
  'Khel',
];

const List<NewsArticle> kArticles = [
  NewsArticle(
    id: 1,
    category: 'Traffic',
    isBreaking: true,
    icon: Icons.subway_rounded,
    gradient: [Color(0xFF133B76), Color(0xFF0D2549)],
    title:
        'Hyderabad Metro Phase 2: Old City aur Airport corridor par naya update',
    source: 'HN24 Desk',
    timeAgo: '5 min ago',
    readTime: '3 min read',
    paragraphs: [
      'Hyderabad ke rozana safar karne walon ke liye badi khabar: Metro Phase 2 ke naye routes par kaam tez ho gaya hai. Old City aur Shamshabad Airport connectivity se lakho commuters ka time bachega.',
      'Peak hours mein Hitec City, Madhapur aur LB Nagar ke beech frequency badhane par bhi discussion chal raha hai.',
    ],
    pullQuote:
        'Roz subah 7 baje traffic alerts ke liye Hyderabad News 24 notifications on rakhein.',
  ),
  NewsArticle(
    id: 2,
    category: 'Sheher',
    isBreaking: false,
    icon: Icons.location_city_rounded,
    gradient: [Color(0xFF6B21A8), Color(0xFF3B0764)],
    title:
        'Charminar & Old City Heritage Walk: Weekend special timings aur parking guide',
    source: 'Sheher Bureau',
    timeAgo: '18 min ago',
    readTime: '2 min read',
    paragraphs: [
      'Is weekend Charminar aur Laad Bazaar area mein visitors ke liye special pedestrian zone aur extra parking arrangements kiye gaye hain.',
      'Morning 7 AM se 10 AM tak heritage photography aur Irani chai lovers ke liye sabse behtareen time rahega.',
    ],
    pullQuote:
        'Seedhi baat: Subah jaldi niklo, bheed aur traffic dono se bacho!',
  ),
  NewsArticle(
    id: 3,
    category: 'Taleem',
    isBreaking: false,
    icon: Icons.school_rounded,
    gradient: [Color(0xFF0F766E), Color(0xFF115E59)],
    title:
        'Telangana Students ke liye naye Tech Scholarships aur Coding Bootcamps ka ailaan',
    source: 'Taleem Desk',
    timeAgo: '42 min ago',
    readTime: '4 min read',
    paragraphs: [
      'Engineering aur degree students ke liye AI, Web Development aur Mobile App Design ke free workshops aur merit scholarships open ho chuke hain.',
      'Interested students official portal par apne college ID aur basic documents ke saath apply kar sakte hain.',
    ],
    pullQuote:
        'Aaj ki skill hi kal ki career security hai — application deadline miss na karein.',
  ),
  NewsArticle(
    id: 4,
    category: 'Khel',
    isBreaking: false,
    icon: Icons.sports_cricket_rounded,
    gradient: [Color(0xFFC2410C), Color(0xFF7C2D12)],
    title:
        'Uppal Stadium Cricket Update: Local youth trials aur weekend match schedule',
    source: 'Khel Desk',
    timeAgo: '1 hr ago',
    readTime: '2 min read',
    paragraphs: [
      'Hyderabad ke young cricketers ke liye Uppal Stadium mein open selection camps aur practice sessions ka schedule release ho gaya hai.',
      'Weekend par hone wale local league matches ke live scores aapko HN24 app mein milte rahenge.',
    ],
    pullQuote:
        'Hyderabad ka jazba, cricket ka junoon — ground par milte hain!',
  ),
  NewsArticle(
    id: 5,
    category: 'Traffic',
    isBreaking: false,
    icon: Icons.traffic_rounded,
    gradient: [Color(0xFFB91C1C), Color(0xFF7F1D1D)],
    title:
        'Gachibowli & ORR Morning Advisory: In flyovers par slow movement expected',
    source: 'Traffic Live',
    timeAgo: '1 hr ago',
    readTime: '2 min read',
    paragraphs: [
      'Office hours mein Gachibowli junction aur Panjagutta road par maintenance ki wajah se halka congestion reh sakta hai.',
      'Alternate routes aur metro use karne ki salah di ja rahi hai.',
    ],
    pullQuote:
        'Time bachana hai toh ghar se nikalne se pehle Traffic tab check kar lo.',
  ),
];

class HyderabadNews24App extends StatefulWidget {
  const HyderabadNews24App({super.key});

  @override
  State<HyderabadNews24App> createState() => _HyderabadNews24AppState();
}

class _HyderabadNews24AppState extends State<HyderabadNews24App> {
  ThemeMode _themeMode = ThemeMode.light;
  final Set<int> _savedIds = {1};

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _toggleSave(int id) {
    setState(() {
      if (_savedIds.contains(id)) {
        _savedIds.remove(id);
      } else {
        _savedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hyderabad News 24',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF133B76),
          primary: const Color(0xFF133B76),
          secondary: const Color(0xFFD93025),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4D8EFF),
          primary: const Color(0xFF4D8EFF),
          secondary: const Color(0xFFFF4B4B),
          brightness: Brightness.dark,
        ),
      ),
      home: MainShell(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
        savedIds: _savedIds,
        onToggleSave: _toggleSave,
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  final Set<int> savedIds;
  final ValueChanged<int> onToggleSave;

  const MainShell({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
    required this.savedIds,
    required this.onToggleSave,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  String _selectedCategory = 'Top Stories';
  String _searchQuery = '';
  List<NewsArticle> _articles = kArticles;
  bool _isLoadingFeed = false;
  final MorningDigestService _digestService = MorningDigestService();

  static const String _whatsAppUrl = 'https://wa.me/919014270010?s=p';

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse(_whatsAppUrl);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      _showMessage('WhatsApp open nahi ho saka. Link: $_whatsAppUrl');
    }
  }

  Future<void> _refreshFeed() async {
    setState(() => _isLoadingFeed = true);
    final fresh = await NewsRssService.fetchLatest();
    if (!mounted) return;
    setState(() {
      _articles = fresh;
      _isLoadingFeed = false;
    });
    _showMessage(
      identical(fresh, kArticles)
          ? 'Offline mode: curated khabrein dikha rahe hain'
          : 'Live Hyderabad news update ho gayi!',
    );
  }

  void _openArticle(NewsArticle article) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArticleDetailScreen(
          article: article,
          isSaved: widget.savedIds.contains(article.id),
          onToggleSave: () => widget.onToggleSave(article.id),
        ),
      ),
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeTab(context),
      _buildDiscoverTab(context),
      _buildSavedTab(context),
      _buildProfileTab(context),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF133B76), Color(0xFF0D2549)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
                border: const Border(
                  bottom: BorderSide(color: Color(0xFFD93025), width: 3),
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                '24',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hyderabad News 24',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Seedhi baat, no bakwas',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Theme',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            ),
          ),
          IconButton(
            tooltip: 'Morning Alerts',
            onPressed: () =>
                _showMessage('Roz subah 7 baje breaking alerts ON!'),
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    final filtered = _selectedCategory == 'Top Stories'
        ? _articles
        : _articles.where((a) => a.category == _selectedCategory).toList();
    final safeFiltered = filtered.isEmpty ? _articles : filtered;
    final featured = safeFiltered.first;
    final listArticles =
        safeFiltered.length > 1 ? safeFiltered.sublist(1) : safeFiltered;

    return RefreshIndicator(
      onRefresh: _refreshFeed,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        children: [
          if (_isLoadingFeed) const LinearProgressIndicator(minHeight: 2),
        // Category Chips
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kCategories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final cat = kCategories[idx];
              final selected = cat == _selectedCategory;
              return ChoiceChip(
                label: Text(cat),
                selected: selected,
                onSelected: (_) => setState(() => _selectedCategory = cat),
                showCheckmark: false,
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        // Morning Brief Banner
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning Hyderabad!',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Roz subah 7 baje khabrein • Telugu + Hyderabadi',
                      style: TextStyle(fontSize: 11.5, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: _openWhatsApp,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                child: const Text('WhatsApp', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Featured Breaking News Card
        GestureDetector(
          onTap: () => _openArticle(featured),
          child: Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                colors: featured.gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD93025),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        featured.isBreaking
                            ? 'BREAKING'
                            : featured.category.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    Icon(featured.icon, color: Colors.white24, size: 48),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      featured.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'serif',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${featured.source} • ${featured.timeAgo}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        IconButton(
                          onPressed: () => widget.onToggleSave(featured.id),
                          icon: Icon(
                            widget.savedIds.contains(featured.id)
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Latest News',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            Text(
              '${filtered.length} updates',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...listArticles.map(_buildNewsTile),
        ],
      ),
    );
  }

  Widget _buildDiscoverTab(BuildContext context) {
    final q = _searchQuery.trim().toLowerCase();
    final results = q.isEmpty
        ? _articles
        : _articles
            .where((a) =>
                a.title.toLowerCase().contains(q) ||
                a.category.toLowerCase().contains(q))
            .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          onChanged: (v) => setState(() => _searchQuery = v),
          decoration: InputDecoration(
            hintText: 'Search Traffic, Sheher, Taleem, Khel...',
            prefixIcon: const Icon(Icons.search_rounded),
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          q.isEmpty ? 'Trending in Hyderabad' : 'Search Results',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        if (results.isEmpty)
          const Padding(
            padding: EdgeInsets.all(32),
            child: Center(
              child: Text('Koi news nahi mili. Doosra keyword try karein.'),
            ),
          )
        else
          ...results.map(_buildNewsTile),
      ],
    );
  }

  Widget _buildSavedTab(BuildContext context) {
    final saved =
        _articles.where((a) => widget.savedIds.contains(a.id)).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Saved Articles (${saved.length})',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        if (saved.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(
              child: Text(
                'Abhi koi article saved nahi hai.\nBookmark icon dabakar save karein.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          )
        else
          ...saved.map(_buildNewsTile),
      ],
    );
  }

  Widget _buildProfileTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFF133B76),
                child: Text(
                  'HN24',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hyderabad News 24',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '@hyder.abadnews24 • Digital Creator',
                    style: TextStyle(fontSize: 12.5, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Row(
          children: [
            Expanded(child: _StatCard(value: '51', label: 'Posts')),
            SizedBox(width: 8),
            Expanded(child: _StatCard(value: '119', label: 'Followers')),
            SizedBox(width: 8),
            Expanded(child: _StatCard(value: '17.9K', label: '30d Views')),
          ],
        ),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(Icons.chat_rounded, color: Color(0xFF25D366)),
          title: const Text('WhatsApp Channel'),
          trailing: const Text('Join →', style: TextStyle(color: Color(0xFF25D366), fontWeight: FontWeight.w700)),
          onTap: _openWhatsApp,
        ),
        const Divider(height: 1),
        SwitchListTile(
          secondary: Icon(
            widget.isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
          ),
          title: const Text('Dark Mode'),
          value: widget.isDark,
          onChanged: (_) => widget.onToggleTheme(),
        ),
        const Divider(height: 1),
        const ListTile(
          leading: Icon(Icons.translate_rounded),
          title: Text('Language'),
          trailing: Text('Telugu + Hyderabadi', style: TextStyle(color: Colors.grey)),
        ),
        const Divider(height: 1),
        SwitchListTile(
          secondary: const Icon(Icons.alarm_rounded, color: Color(0xFFD93025)),
          title: const Text('Morning Digest (7:00 AM)'),
          subtitle: Text(
            _digestService.statusLabel(),
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          value: _digestService.isEnabled,
          onChanged: (enabled) {
            setState(() => _digestService.isEnabled = enabled);
            _showMessage(
              enabled
                  ? 'Morning Digest ON: ${_digestService.statusLabel()}'
                  : 'Morning Digest pause ho gaya',
            );
          },
        ),
      ],
    );
  }

  Widget _buildNewsTile(NewsArticle article) {
    final saved = widget.savedIds.contains(article.id);
    return InkWell(
      onTap: () => _openArticle(article),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.category.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFD93025),
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    article.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        '${article.source} • ${article.timeAgo}',
                        style: const TextStyle(fontSize: 11.5, color: Colors.grey),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => widget.onToggleSave(article.id),
                        child: Icon(
                          saved
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          size: 18,
                          color: saved ? const Color(0xFFD93025) : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: article.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(article.icon, color: Colors.white, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

class ArticleDetailScreen extends StatefulWidget {
  final NewsArticle article;
  final bool isSaved;
  final VoidCallback onToggleSave;

  const ArticleDetailScreen({
    super.key,
    required this.article,
    required this.isSaved,
    required this.onToggleSave,
  });

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  double _fontSize = 15.5;
  bool _isPlaying = false;
  late bool _saved;

  @override
  void initState() {
    super.initState();
    _saved = widget.isSaved;
  }

  void _cycleFontSize() {
    setState(() {
      _fontSize = _fontSize == 15.5 ? 18.0 : (_fontSize == 18.0 ? 13.5 : 15.5);
    });
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.article;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hyderabad News 24', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
        actions: [
          TextButton(
            onPressed: _cycleFontSize,
            child: const Text('Aa', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          ),
          IconButton(
            onPressed: () {
              widget.onToggleSave();
              setState(() => _saved = !_saved);
            },
            icon: Icon(_saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Article link copied to share!')),
              );
            },
            icon: const Icon(Icons.share_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 90),
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: a.gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(a.icon, color: Colors.white, size: 64),
          ),
          const SizedBox(height: 16),
          Text(
            a.category.toUpperCase(),
            style: const TextStyle(
              color: Color(0xFFD93025),
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            a.title,
            style: const TextStyle(
              fontFamily: 'serif',
              fontSize: 22,
              fontWeight: FontWeight.w800,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${a.source} • ${a.timeAgo} • ${a.readTime}',
            style: const TextStyle(color: Colors.grey, fontSize: 12.5),
          ),
          const Divider(height: 28),
          ...a.paragraphs.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                p,
                style: TextStyle(fontSize: _fontSize, height: 1.65),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              border: const Border(
                left: BorderSide(color: Color(0xFFD93025), width: 3),
              ),
              color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Text(
              a.pullQuote,
              style: TextStyle(
                fontSize: _fontSize - 0.5,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(() => _isPlaying = !_isPlaying);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_isPlaying ? 'Audio news chal raha hai...' : 'Audio paused'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        backgroundColor: const Color(0xFFD93025),
        foregroundColor: Colors.white,
        icon: Icon(_isPlaying ? Icons.pause_rounded : Icons.headphones_rounded),
        label: Text(_isPlaying ? 'Playing...' : 'Listen'),
      ),
    );
  }
}
