import 'package:flutter/material.dart';
import 'app_store.dart';

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State {
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _errorText;

  void _login() {
    if (_passwordController.text.trim() == '1234') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Directionality(
            textDirection: TextDirection.rtl,
            child: AdminDashboardPage(),
          ),
        ),
      );
    } else {
      setState(() {
        _errorText = 'رمز عبور اشتباه است (پیش‌فرض: 1234)';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F3F5),
        appBar: AppBar(
          title: const Text(
            'ورود به پنل مدیریت',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF0F4C5C),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                color: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 36,
                        backgroundColor: Color(0xFF0F4C5C),
                        child: Icon(
                          Icons.admin_panel_settings,
                          size: 40,
                          color: Color(0xFFC89B3C),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'پنل مدیریت نی شکسته',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F4C5C),
                        ),
                      ),
                      const SizedBox(height: 22),
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        onSubmitted: (_) => _login(),
                        decoration: InputDecoration(
                          labelText: 'رمز عبور',
                          errorText: _errorText,
                          filled: true,
                          fillColor: const Color(0xFFF6F8F9),
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _login,
                          icon: const Icon(Icons.login),
                          label: const Text(
                            'ورود به پیشخوان',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F4C5C),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State {
  int _selectedIndex = 0;
  final store = AppStore.instance;

  final _titles = [
    'پیشخوان',
    'آمار و گزارش‌ها',
    'مدیریت اطلاعیه‌ها',
    'مدیریت کلیپ‌های کوتاه',
    'مدیریت ویدیوهای جلسات',
    'مدیریت صوت‌های سخنرانی',
    'مدیریت فایل‌های صوتی دیگر',
    'مدیریت تالیفات و کتاب‌ها',
    'مدیریت اشعار حاج آقا',
    'مدیریت اعمال عبادی',
    'مدیریت گالری تصاویر',
    'مدیریت خاطرات استاد',
    'صفحه معرفی حاج آقا',
    'لینک شبکه‌های اجتماعی',
  ];

  final _icons = [
    Icons.dashboard_outlined,
    Icons.bar_chart_outlined,
    Icons.campaign_outlined,
    Icons.movie_outlined,
    Icons.video_library_outlined,
    Icons.headphones_outlined,
    Icons.library_music_outlined,
    Icons.menu_book_outlined,
    Icons.auto_stories_outlined,
    Icons.auto_awesome_outlined,
    Icons.photo_library_outlined,
    Icons.forum_outlined,
    Icons.person_outline,
    Icons.share_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 860;

    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF0F3F5),
          appBar: AppBar(
            title: Text(
              _titles[_selectedIndex],
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            backgroundColor: const Color(0xFF0F4C5C),
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          drawer: isWide ? null : Drawer(child: _buildSidebar()),
          body: Row(
            children: [
              if (isWide) SizedBox(width: 240, child: _buildSidebar()),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: _buildCurrentSection(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebar() {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'بخش‌های مدیریت',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F4C5C),
                fontSize: 15,
              ),
            ),
          ),
          const Divider(height: 1),
          for (int i = 0; i < _titles.length; i++)
            ListTile(
              leading: Icon(
                _icons[i],
                color: _selectedIndex == i ? const Color(0xFF0F4C5C) : Colors.black54,
              ),
              title: Text(
                _titles[i],
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: _selectedIndex == i ? FontWeight.bold : FontWeight.normal,
                  color: _selectedIndex == i ? const Color(0xFF0F4C5C) : Colors.black87,
                ),
              ),
              selected: _selectedIndex == i,
              selectedTileColor: const Color(0xFF0F4C5C).withOpacity(0.08),
              onTap: () {
                setState(() => _selectedIndex = i);
                if (Scaffold.of(context).isDrawerOpen) {
                  Navigator.pop(context);
                }
              },
            ),
        ],
      ),
    );
  }

  Widget _buildCurrentSection() {
    switch (_selectedIndex) {
      case 0:
        return _buildOverview();
      case 1:
        return _buildAnalyticsPage();
      case 2:
        return _buildAnnouncementsManager();
      case 3:
        return _buildMediaManager('کلیپ کوتاه', store.clips, Icons.movie);
      case 4:
        return _buildMediaManager('ویدیو', store.videos, Icons.video_library);
      case 5:
        return _buildMediaManager('صوت سخنرانی', store.audios, Icons.headphones);
      case 6:
        return _buildMediaManager('فایل صوتی دیگر', store.otherAudios, Icons.library_music);
      case 7:
        return _buildMediaManager('کتاب / PDF', store.books, Icons.menu_book);
      case 8:
        return _buildMediaManager('شعر', store.poems, Icons.auto_stories);
      case 9:
        return _buildMediaManager('عمل عبادی', store.prayers, Icons.auto_awesome);
      case 10:
        return _buildMediaManager('تصویر', store.gallery, Icons.photo_library);
      case 11:
        return _buildMediaManager('خاطره', store.memories, Icons.forum);
      case 12:
        return _buildBioEditor();
      case 13:
        return _buildSocialLinksEditor();
      default:
        return _buildOverview();
    }
  }

  Widget _buildOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            _statCard('کل بازدیدها', '${store.totalViews}', Icons.visibility, const Color(0xFF0F4C5C)),
            _statCard('کل لایک‌ها', '${store.totalLikes}', Icons.favorite, Colors.redAccent),
            _statCard('کل دانلودها', '${store.totalDownloads}', Icons.download, const Color(0xFF2F855A)),
            _statCard('کلیپ‌ها', '${store.clips.length}', Icons.movie, const Color(0xFFD69E2E)),
            _statCard('ویدیوها', '${store.videos.length}', Icons.video_library, const Color(0xFF2B6CB0)),
            _statCard('صوت‌های سخنرانی', '${store.audios.length}', Icons.headphones, const Color(0xFFC89B3C)),
            _statCard('صوت‌های دیگر', '${store.otherAudios.length}', Icons.library_music, const Color(0xFF319795)),
            _statCard('کتاب‌ها', '${store.books.length}', Icons.menu_book, const Color(0xFF6B46C1)),
            _statCard('اشعار', '${store.poems.length}', Icons.auto_stories, const Color(0xFF9B2C2C)),
            _statCard('اعمال عبادی', '${store.prayers.length}', Icons.auto_awesome, const Color(0xFF2C7A7B)),
            _statCard('گالری تصاویر', '${store.gallery.length}', Icons.photo_library, const Color(0xFF3182CE)),
            _statCard('خاطرات استاد', '${store.memories.length}', Icons.forum, const Color(0xFFDD6B20)),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'دسترسی سریع به بخش‌ها',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F4C5C)),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (int i = 1; i < _titles.length; i++)
              ActionChip(
                avatar: Icon(_icons[i], size: 18, color: const Color(0xFF0F4C5C)),
                label: Text(_titles[i]),
                backgroundColor: Colors.white,
                onPressed: () => setState(() => _selectedIndex = i),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnalyticsPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            _statCard('مجموع بازدیدها', '${store.totalViews}', Icons.visibility, const Color(0xFF0F4C5C)),
            _statCard('مجموع لایک‌ها', '${store.totalLikes}', Icons.favorite, Colors.redAccent),
            _statCard('مجموع دانلودها', '${store.totalDownloads}', Icons.download, const Color(0xFF2F855A)),
          ],
        ),
        const SizedBox(height: 24),
        _buildAnalyticsGroup('آمار کلیپ‌های کوتاه', store.clips, Icons.movie),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار ویدیوهای جلسات', store.videos, Icons.video_library),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار صوت‌های سخنرانی', store.audios, Icons.headphones),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار فایل‌های صوتی دیگر', store.otherAudios, Icons.library_music),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار تالیفات و کتاب‌ها', store.books, Icons.menu_book),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار اشعار حاج آقا', store.poems, Icons.auto_stories),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار اعمال عبادی', store.prayers, Icons.auto_awesome),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار گالری تصاویر', store.gallery, Icons.photo_library),
        const SizedBox(height: 16),
        _buildAnalyticsGroup('آمار خاطرات استاد', store.memories, Icons.forum),
      ],
    );
  }

  Widget _buildAnalyticsGroup(String title, List list, IconData icon) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF0F4C5C)),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F4C5C))),
              ],
            ),
            const Divider(height: 20),
            if (list.isEmpty)
              const Text('موردی ثبت نشده است.')
            else
              ...list.map((item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(item['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                        ),
                        _miniStatBadge(Icons.visibility, '${item['views'] ?? 0}', const Color(0xFF0F4C5C)),
                        const SizedBox(width: 8),
                        _miniStatBadge(Icons.favorite, '${item['likes'] ?? 0}', Colors.redAccent),
                        const SizedBox(width: 8),
                        _miniStatBadge(Icons.download, '${item['downloads'] ?? 0}', const Color(0xFF2F855A)),
                      ],
                    ),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _miniStatBadge(IconData icon, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 195,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.14),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementsManager() {
    final titleCtrl = TextEditingController();
    final dateCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ثبت اطلاعیه جدید', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                TextField(controller: titleCtrl, decoration: _inputDecoration('عنوان اطلاعیه', Icons.title)),
                const SizedBox(height: 10),
                TextField(controller: dateCtrl, decoration: _inputDecoration('تاریخ / زمان', Icons.event)),
                const SizedBox(height: 10),
                TextField(controller: bodyCtrl, maxLines: 3, decoration: _inputDecoration('متن اطلاعیه', Icons.notes)),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    if (titleCtrl.text.trim().isEmpty) return;
                    setState(() {
                      store.announcements.insert(0, {
                        'id': DateTime.now().millisecondsSinceEpoch.toString(),
                        'title': titleCtrl.text.trim(),
                        'date': dateCtrl.text.trim(),
                        'body': bodyCtrl.text.trim(),
                        'views': 0,
                      });
                    });
                    _showSnack('اطلاعیه ثبت شد.');
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('انتشار اطلاعیه'),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F4C5C), foregroundColor: Colors.white),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...store.announcements.asMap().entries.map((entry) {
          final item = entry.value;
          return Card(
            color: Colors.white,
            child: ListTile(
              title: Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${item['date']}\n${item['body']}'),
                    const SizedBox(height: 6),
                    _miniStatBadge(Icons.visibility, 'بازدید: ${item['views']}', const Color(0xFF0F4C5C)),
                  ],
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () {
                  setState(() => store.announcements.removeAt(entry.key));
                },
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildMediaManager(String label, List list, IconData icon) {
    final titleCtrl = TextEditingController();
    final yearCtrl = TextEditingController(text: '1405');
    final urlCtrl = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('افزودن $label جدید', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                TextField(controller: titleCtrl, decoration: _inputDecoration('عنوان $label', Icons.title)),
                const SizedBox(height: 10),
                TextField(controller: yearCtrl, decoration: _inputDecoration('سال انتشار', Icons.calendar_today)),
                const SizedBox(height: 10),
                TextField(controller: urlCtrl, decoration: _inputDecoration('لینک مستقیم روی هاست', Icons.link)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        _showSnack('پس از اتصال هاست، فایل $label مستقیم از سیستم آپلود خواهد شد.');
                      },
                      icon: const Icon(Icons.upload_file),
                      label: Text('آپلود فایل $label'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        if (titleCtrl.text.trim().isEmpty) return;
                        setState(() {
                          list.insert(0, {
                            'id': DateTime.now().millisecondsSinceEpoch.toString(),
                            'title': titleCtrl.text.trim(),
                            'year': yearCtrl.text.trim(),
                            'url': urlCtrl.text.trim(),
                            'fileName': 'فایل جدید',
                            'views': 0,
                            'likes': 0,
                            'downloads': 0,
                          });
                        });
                        _showSnack('$label جدید اضافه شد.');
                      },
                      icon: const Icon(Icons.save),
                      label: Text('ذخیره $label'),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F4C5C), foregroundColor: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...list.asMap().entries.map((entry) {
          final item = entry.value;
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Icon(icon, color: const Color(0xFF0F4C5C)),
              title: Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('سال: ${item['year']}', style: const TextStyle(fontSize: 12)),
                    _miniStatBadge(Icons.visibility, 'بازدید: ${item['views'] ?? 0}', const Color(0xFF0F4C5C)),
                    _miniStatBadge(Icons.favorite, 'لایک: ${item['likes'] ?? 0}', Colors.redAccent),
                    _miniStatBadge(Icons.download, 'دانلود: ${item['downloads'] ?? 0}', const Color(0xFF2F855A)),
                  ],
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () {
                  setState(() => list.removeAt(entry.key));
                },
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildBioEditor() {
    final bioCtrl = TextEditingController(text: store.masterBio);
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('ویرایش معرفی و زندگی‌نامه حاج آقا', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            TextField(controller: bioCtrl, maxLines: 6, decoration: _inputDecoration('متن معرفی', Icons.edit_note)),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              onPressed: () {
                store.masterBio = bioCtrl.text.trim();
                _showSnack('متن معرفی ذخیره شد.');
              },
              icon: const Icon(Icons.save),
              label: const Text('ذخیره معرفی'),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F4C5C), foregroundColor: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialLinksEditor() {
    final controllers = {
      for (var entry in store.socialLinks.entries)
        entry.key: TextEditingController(text: entry.value),
    };
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('مدیریت لینک شبکه‌های اجتماعی', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            ...controllers.entries.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextField(controller: e.value, decoration: _inputDecoration('لینک ${e.key}', Icons.link)),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                for (var e in controllers.entries) {
                  store.socialLinks[e.key] = e.value.text.trim();
                }
                _showSnack('همه لینک‌ها ذخیره شدند.');
              },
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('ذخیره لینک‌ها'),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F4C5C), foregroundColor: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: const Color(0xFFF6F8F9),
      prefixIcon: Icon(icon, color: const Color(0xFF0F4C5C)),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    );
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: const Color(0xFF0F4C5C)),
    );
  }
}