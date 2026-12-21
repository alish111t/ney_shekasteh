import 'package:flutter/material.dart';

class StudentAudioPage extends StatefulWidget {
  const StudentAudioPage({super.key});

  @override
  State createState() => _StudentAudioPageState();
}

class _StudentAudioPageState extends State {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  final List _audios = [
    {
      'title': 'سخنرانی اول: ادب در مسیر سلوک',
      'year': '1405',
      'views': 92,
      'likes': 34,
      'downloads': 19,
    },
    {
      'title': 'سخنرانی دوم: صبر و آرامش قلب',
      'year': '1405',
      'views': 75,
      'likes': 28,
      'downloads': 14,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _audios.where((item) {
      final t = (item['title'] ?? '').toString().toLowerCase();
      return t.contains(_query.trim().toLowerCase());
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7F8),
        appBar: AppBar(
          title: const Text(
            'صوت‌های منتخب شاگرد استاد',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF0F4C5C),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(14, 14, 14, 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF0F4C5C).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'این بخش صرفاً شامل فایل‌های صوتی سخنرانی‌های مورد تایید استاد می‌باشد.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF0F4C5C)),
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (val) => setState(() => _query = val),
                decoration: InputDecoration(
                  hintText: 'جستجو در صوت‌های سخنرانی...',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF0F4C5C)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('صوتی با این عنوان پیدا نشد.'))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      backgroundColor: Color(0xFF0F4C5C),
                                      child: Icon(Icons.headphones, color: Colors.white),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item['title'] ?? '',
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'سال ${item['year'] ?? ''}  •  فقط صوتی',
                                            style: const TextStyle(fontSize: 12, color: Colors.black54),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(height: 20),
                                Row(
                                  children: [
                                    const Icon(Icons.visibility, size: 17, color: Color(0xFF0F4C5C)),
                                    const SizedBox(width: 4),
                                    Text('${item['views']}', style: const TextStyle(fontSize: 12)),
                                    const SizedBox(width: 16),
                                    InkWell(
                                      onTap: () => setState(() => item['likes'] = (item['likes'] ?? 0) + 1),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.favorite_border, size: 17, color: Colors.redAccent),
                                          const SizedBox(width: 4),
                                          Text('${item['likes']}', style: const TextStyle(fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    InkWell(
                                      onTap: () => setState(() => item['downloads'] = (item['downloads'] ?? 0) + 1),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.download, size: 17, color: Color(0xFF2F855A)),
                                          const SizedBox(width: 4),
                                          Text('${item['downloads']}', style: const TextStyle(fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                    const Spacer(),
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        setState(() => item['views'] = (item['views'] ?? 0) + 1);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('بازدید ثبت شد (پخش‌کننده صوت داخلی به زودی فعال می‌شود).'),
                                            backgroundColor: Color(0xFF0F4C5C),
                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.play_arrow, size: 18),
                                      label: const Text('پخش صوت'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF0F4C5C),
                                        foregroundColor: Colors.white,
                                      ),
                                    ),
                                  ],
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
    );
  }
}