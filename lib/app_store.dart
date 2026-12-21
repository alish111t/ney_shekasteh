import 'package:flutter/material.dart';

class AppStore extends ChangeNotifier {
  static final AppStore instance = AppStore._internal();
  AppStore._internal();

  // وضعیت کاربر (برای ورود با پیامک)
  bool isLoggedIn = false;
  String userPhone = '';
  String userName = 'کاربر مهمان';

  String masterBio =
      'پایگاه رسمی نشر آثار، سخنرانی‌ها، کتاب‌ها و خاطرات اولیاء الله حاج آقا مصطفی صدقیانی (نی شکسته).';

  final Map socialLinks = {
    'بله': '',
    'ایتا': '',
    'تلگرام': '',
    'اینستاگرام': '',
    'یوتیوب': '',
    'آپارات': '',
  };

  final List announcements = [
    {
      'id': 'a1',
      'title': 'جلسه هفتگی اخلاق و تفسیر',
      'date': 'پنج‌شنبه ۲۶ آذر ۱۴۰۵',
      'body': 'جلسه این هفته بعد از نماز مغرب و عشاء برگزار می‌گردد.',
      'views': 124,
    },
  ];

  final List clips = [
    {
      'id': 'c1',
      'title': 'کلیپ کوتاه: کلید آرامش دل',
      'year': '1405',
      'url': '',
      'fileName': 'aramesh.mp4',
      'views': 512,
      'likes': 143,
      'downloads': 76,
    },
  ];

  final List videos = [
    {
      'id': 'v1',
      'title': 'شرح حکمت اول نهج‌البلاغه',
      'year': '1405',
      'url': '',
      'fileName': 'hekmat1.mp4',
      'views': 340,
      'likes': 89,
      'downloads': 42,
    },
  ];

  final List audios = [
    {
      'id': 'au1',
      'title': 'مراقبه و محاسبه نفس',
      'year': '1404',
      'url': '',
      'fileName': 'moraghebeh.mp3',
      'views': 215,
      'likes': 64,
      'downloads': 51,
    },
  ];

  final List books = [
    {
      'id': 'b1',
      'title': 'گزیده بیانات و معارف',
      'year': '1403',
      'url': '',
      'fileName': 'gozideh.pdf',
      'views': 180,
      'likes': 52,
      'downloads': 78,
    },
  ];

  void loginUser(String phone, String name) {
    isLoggedIn = true;
    userPhone = phone;
    userName = name.isEmpty ? 'کاربر نی شکسته' : name;
    notifyListeners();
  }

  void logoutUser() {
    isLoggedIn = false;
    userPhone = '';
    userName = 'کاربر مهمان';
    notifyListeners();
  }

  void recordView(Map item) {
    item['views'] = (item['views'] ?? 0) + 1;
    notifyListeners();
  }

  void recordLike(Map item) {
    item['likes'] = (item['likes'] ?? 0) + 1;
    notifyListeners();
  }

  void recordDownload(Map item) {
    item['downloads'] = (item['downloads'] ?? 0) + 1;
    notifyListeners();
  }

  int _sumField(List list, String field) {
    int sum = 0;
    for (var i in list) {
      sum += (i[field] ?? 0) as int;
    }
    return sum;
  }

  int get totalViews =>
      _sumField(announcements, 'views') +
      _sumField(clips, 'views') +
      _sumField(videos, 'views') +
      _sumField(audios, 'views') +
      _sumField(books, 'views');

  int get totalLikes =>
      _sumField(clips, 'likes') +
      _sumField(videos, 'likes') +
      _sumField(audios, 'likes') +
      _sumField(books, 'likes');

  int get totalDownloads =>
      _sumField(clips, 'downloads') +
      _sumField(videos, 'downloads') +
      _sumField(audios, 'downloads') +
      _sumField(books, 'downloads');
}