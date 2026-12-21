import 'package:flutter/material.dart';
import 'app_store.dart';
import 'privacy_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State createState() => _AuthPageState();
}

class _AuthPageState extends State {
  final _phoneCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  bool _codeSent = false;
  String? _error;

  void _sendCode() {
    final phone = _phoneCtrl.text.trim();
    if (phone.length < 10) {
      setState(() => _error = 'لطفاً شماره موبایل معتبر وارد کنید.');
      return;
    }
    setState(() {
      _error = null;
      _codeSent = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('کد تایید پیامکی ارسال شد (کد تستی فعلی: 1234)'),
        backgroundColor: Color(0xFF0F4C5C),
      ),
    );
  }

  void _verifyCode() {
    if (_codeCtrl.text.trim() == '1234') {
      AppStore.instance.loginUser(
        _phoneCtrl.text.trim(),
        _nameCtrl.text.trim(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('با موفقیت وارد حساب کاربری شدید.'),
          backgroundColor: Color(0xFF0F4C5C),
        ),
      );
      Navigator.pop(context);
    } else {
      setState(() => _error = 'کد تایید اشتباه است (کد تستی: 1234)');
    }
  }

  void _confirmDeleteAccount() {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('حذف کامل حساب کاربری'),
          content: const Text(
            'آیا مطمئن هستید که می‌خواهید حساب کاربری و اطلاعات خود را به صورت کامل حذف کنید؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('انصراف'),
            ),
            ElevatedButton(
              onPressed: () {
                AppStore.instance.logoutUser();
                setState(() => _codeSent = false);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('حساب کاربری شما با موفقیت حذف شد.'),
                    backgroundColor: Colors.redAccent,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text('حذف حساب'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F3F5),
        appBar: AppBar(
          title: const Text(
            'حساب کاربری',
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
                  padding: const EdgeInsets.all(24),
                  child: store.isLoggedIn
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircleAvatar(
                              radius: 36,
                              backgroundColor: Color(0xFF0F4C5C),
                              child: Icon(Icons.person, size: 40, color: Color(0xFFC89B3C)),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              store.userName,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              store.userPhone,
                              style: const TextStyle(fontSize: 14, color: Colors.black54),
                            ),
                            const SizedBox(height: 22),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  store.logoutUser();
                                  setState(() => _codeSent = false);
                                },
                                icon: const Icon(Icons.logout, color: Color(0xFF0F4C5C)),
                                label: const Text(
                                  'خروج از حساب کاربری',
                                  style: TextStyle(color: Color(0xFF0F4C5C)),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: TextButton.icon(
                                onPressed: _confirmDeleteAccount,
                                icon: const Icon(Icons.delete_forever, color: Colors.redAccent),
                                label: const Text(
                                  'حذف کامل حساب کاربری',
                                  style: TextStyle(color: Colors.redAccent),
                                ),
                              ),
                            ),
                            const Divider(height: 24),
                            TextButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const PrivacyPage()),
                                );
                              },
                              icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                              label: const Text('قوانین و حریم خصوصی'),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircleAvatar(
                              radius: 34,
                              backgroundColor: Color(0xFF0F4C5C),
                              child: Icon(Icons.sms_outlined, size: 34, color: Color(0xFFC89B3C)),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              _codeSent ? 'تایید کد پیامکی' : 'ورود / ثبت‌نام با شماره موبایل',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0F4C5C),
                              ),
                            ),
                            const SizedBox(height: 18),
                            if (!_codeSent) ...[
                              TextField(
                                controller: _nameCtrl,
                                decoration: InputDecoration(
                                  labelText: 'نام و نام خانوادگی (اختیاری)',
                                  filled: true,
                                  fillColor: const Color(0xFFF6F8F9),
                                  prefixIcon: const Icon(Icons.person_outline),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: _phoneCtrl,
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  labelText: 'شماره موبایل (مثلاً 09123456789)',
                                  errorText: _error,
                                  filled: true,
                                  fillColor: const Color(0xFFF6F8F9),
                                  prefixIcon: const Icon(Icons.phone_android),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: _sendCode,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0F4C5C),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('ارسال کد تایید پیامکی'),
                                ),
                              ),
                            ] else ...[
                              Text(
                                'کد تایید به شماره ${_phoneCtrl.text} ارسال شد.',
                                style: const TextStyle(fontSize: 13, color: Colors.black54),
                              ),
                              const SizedBox(height: 14),
                              TextField(
                                controller: _codeCtrl,
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  labelText: 'کد تایید ۴ رقمی',
                                  errorText: _error,
                                  filled: true,
                                  fillColor: const Color(0xFFF6F8F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: _verifyCode,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0F4C5C),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('تایید و ورود'),
                                ),
                              ),
                              TextButton(
                                onPressed: () => setState(() => _codeSent = false),
                                child: const Text('تغییر شماره موبایل'),
                              ),
                            ],
                            const Divider(height: 24),
                            TextButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const PrivacyPage()),
                                );
                              },
                              icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                              label: const Text('قوانین و حریم خصوصی'),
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