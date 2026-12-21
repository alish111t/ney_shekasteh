import 'package:flutter/material.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F3F5),
        appBar: AppBar(
          title: const Text(
            'قوانین و حریم خصوصی',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF0F4C5C),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Card(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'سیاست حفظ حریم خصوصی اپلیکیشن نی شکسته',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F4C5C),
                        ),
                      ),
                      Divider(height: 28),
                      Text(
                        '۱. اطلاعات جمع‌آوری‌شده\n'
                        'کاربران می‌توانند بدون نیاز به ثبت‌نام (به عنوان مهمان) از تمام آثار صوتی، تصویری و متنی استفاده کنند. در صورت ثبت‌نام اختیاری، صرفاً شماره موبایل و نام نمایشی کاربر برای ذخیره علاقه‌مندی‌ها و آمار تعاملات ثبت می‌شود.\n\n'
                        '۲. نحوه استفاده از اطلاعات\n'
                        'اطلاعات کاربران فقط برای احراز هویت پیامکی، بهبود کیفیت خدمات و ثبت آمار داخلی (بازدید، لایک و دانلود) استفاده می‌شود و تحت هیچ شرایطی به اشخاص یا سازمان‌های دیگر فروخته یا واگذار نمی‌گردد.\n\n'
                        '۳. حذف حساب کاربری\n'
                        'کاربران در هر زمان می‌توانند از طریق بخش «حساب کاربری» روی گزینه «حذف کامل حساب کاربری» کلیک کنند تا اطلاعات حساب آن‌ها حذف شود.\n\n'
                        '۴. حقوق نشر محتوا\n'
                        'تمامی آثار، سخنرانی‌ها، کتاب‌ها و اشعار منتشرشده متعلق به پایگاه رسمی آثار حاج آقا مصطفی صدقیانی (نی شکسته) است.',
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.9,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.justify,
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