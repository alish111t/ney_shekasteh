import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateService {
  static const String versionUrl = 'https://neyshekasteh.com/version.json';

  static Future<void> checkForUpdate(BuildContext context) async {
    // این بخش فقط روی اندروید اجرا می‌شود (نه روی نسخه وب)
    if (kIsWeb) return;

    try {
      final response = await http
          .get(Uri.parse(versionUrl))
          .timeout(const Duration(seconds: 6));

      if (response.statusCode != 200) return;

      final data = jsonDecode(utf8.decode(response.bodyBytes));
      final int latestVersion = data['latest_version'] ?? 1;
      final String apkUrl = data['apk_url'] ?? 'https://neyshekasteh.com';
      final String message =
          data['message'] ?? 'نسخه جدید اپلیکیشن آماده دانلود است.';

      final packageInfo = await PackageInfo.fromPlatform();
      final int currentBuildNumber = int.tryParse(packageInfo.buildNumber) ?? 1;

      if (latestVersion > currentBuildNumber && context.mounted) {
        _showUpdateDialog(context, apkUrl, message);
      }
    } catch (_) {
      // اگر اینترنت قطع بود یا سرور جواب نداد، اپ بدون خطا ادامه می‌دهد
    }
  }

  static void _showUpdateDialog(
      BuildContext context, String apkUrl, String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Row(
            children: [
              Icon(Icons.system_update, color: Color(0xFF0F4C5C)),
              SizedBox(width: 8),
              Text(
                'نسخه جدید در دسترس است',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F4C5C),
                ),
              ),
            ],
          ),
          content: Text(message, style: const TextStyle(fontSize: 14)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('فعلاً نه'),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                final uri = Uri.parse(apkUrl);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.download, size: 18),
              label: const Text('دانلود نسخه جدید'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0F4C5C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}