import 'package:flutter/material.dart';
import 'social_page.dart';
import 'audio_page.dart';
import 'about_page.dart';
import 'video_page.dart';
import 'books_page.dart';
import 'prayers_page.dart';
import 'gallery_page.dart';
import 'announcements_page.dart';
import 'memories_page.dart';
import 'admin_page.dart';
import 'search_page.dart';
import 'clips_page.dart';
import 'auth_page.dart';
import 'poems_page.dart';
import 'student_audio_page.dart';
import 'privacy_page.dart';
import 'update_service.dart';

// برای انتشار نهایی در بازار، مایکت، گوگل‌پلی و اپ‌استور این را false کنید
const bool showAdminButton = true;

void main() {
  runApp(const NeyShekastehApp());
}

class NeyShekastehApp extends StatelessWidget {
  const NeyShekastehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'نی شکسته',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F4C5C),
          secondary: const Color(0xFFC89B3C),
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State createState() => _HomePageState();
}

class _HomePageState extends State {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showAnnouncementPopup();
      UpdateService.checkForUpdate(context);
    });
  }

  void _showAnnouncementPopup() {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.notifications_active, color: Color(0xFFC89B3C)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'اطلاعیه جدید',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F4C5C),
                  ),
                ),
              ),
            ],
          ),
          content: const Text(
            'جلسه اخلاق و تفسیر این هفته روز پنج‌شنبه بعد از نماز مغرب و عشاء برگزار می‌گردد.',
            style: TextStyle(height: 1.6),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('بستن'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AnnouncementsPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0F4C5C),
                foregroundColor: Colors.white,
              ),
              child: const Text('همه اطلاعیه‌ها'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List sections = [
      {'title': 'معرفی حاج آقا', 'icon': Icons.person, 'page': const AboutPage()},
      {'title': 'اطلاعیه‌ها', 'icon': Icons.campaign, 'page': const AnnouncementsPage()},
      {'title': 'ویدیوهای جلسات', 'icon': Icons.video_library, 'page': const VideoPage()},
      {'title': 'کلیپ‌های کوتاه', 'icon': Icons.play_circle_fill, 'page': const ClipsPage()},
      {'title': 'صوت‌های سخنرانی', 'icon': Icons.headphones, 'page': const AudioPage()},
      {'title': 'فایل‌های صوتی دیگر', 'icon': Icons.library_music, 'page': const StudentAudioPage()},
      {'title': 'تالیفات و کتاب‌ها', 'icon': Icons.menu_book, 'page': const BooksPage()},
      {'title': 'اشعار حاج آقا', 'icon': Icons.auto_stories, 'page': const PoemsPage()},
      {'title': 'اعمال عبادی', 'icon': Icons.auto_awesome, 'page': const PrayersPage()},
      {'title': 'گالری تصاویر', 'icon': Icons.photo_library, 'page': const GalleryPage()},
      {'title': 'خاطرات استاد', 'icon': Icons.forum, 'page': const MemoriesPage()},
      {'title': 'قوانین و حریم خصوصی', 'icon': Icons.privacy_tip_outlined, 'page': const PrivacyPage()},
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final int crossAxisCount = screenWidth > 750 ? 4 : 2;
    final double childAspectRatio = screenWidth > 750 ? 1.15 : 1.45;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'نی شکسته',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F4C5C),
        leading: showAdminButton
            ? IconButton(
                icon: const Icon(Icons.admin_panel_settings, color: Colors.white70),
                tooltip: 'پنل مدیریت',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AdminLoginPage()),
                  );
                },
              )
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            tooltip: 'حساب کاربری / ورود با پیامک',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AuthPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            tooltip: 'جستجو در کل آثار',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            tooltip: 'ارتباط با ما و شبکه‌ها',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SocialPage()),
              );
            },
          ),
        ],
      ),
      body: Container(
        color: const Color(0xFFF6F7F8),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F4C5C),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFC89B3C),
                          ),
                          child: const CircleAvatar(
                            radius: 42,
                            backgroundImage: AssetImage('assets/master.png'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'پایگاه آثار ارزشمند اولیاء الله حاج آقا مصطفی صدقیانی',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1.5,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'به اپلیکیشن رسمی نی شکسته خوش آمدید.',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SearchPage()),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Color(0xFF0F4C5C), size: 20),
                          SizedBox(width: 8),
                          Text(
                            'جستجو در کتاب‌ها، سخنرانی‌ها، ویدیوها...',
                            style: TextStyle(color: Colors.black54, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: childAspectRatio,
                      ),
                      itemCount: sections.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.white,
                          elevation: 1.5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => sections[index]['page'],
                                ),
                              );
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  sections[index]['icon'],
                                  size: 34,
                                  color: const Color(0xFF0F4C5C),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  sections[index]['title'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}