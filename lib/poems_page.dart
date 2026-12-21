import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PoemsPage extends StatefulWidget {
  const PoemsPage({super.key});

  @override
  State createState() => _PoemsPageState();
}

class _PoemsPageState extends State {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  final List _poems = [
    {
      'title': 'نی شکسته',
      'year': '1404',
      'body': 'بشنو از این نی شکسته راز دل\nکو به هر نغمه گشاید باب وصل\nدر سکوت شب صدای یاد دوست\nمی‌زند بر جان مشتاقان چنگ عشق',
      'views': 210,
      'likes': 95,
    },
    {
      'title': 'نغمه سحر',
      'year': '1405',
      'body': 'ای خوش آن دم که دلم یاد تو دارد بر لب\nجان ز شوق تو شود روشن و بی‌تاب در شب',
      'views': 148,
      'likes': 63,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _poems.where((item) {
      final t = (item['title'] ?? '').toString().toLowerCase();
      final b = (item['body'] ?? '').toString().toLowerCase();
      final q = _query.trim().toLowerCase();
      return t.contains(q) || b.contains(q);
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7F8),
        appBar: AppBar(
          title: const Text(
            'اشعار حاج آقا',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF0F4C5C),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (val) => setState(() => _query = val),
                decoration: InputDecoration(
                  hintText: 'جستجو در عنوان یا متن اشعار...',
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
                  ? const Center(child: Text('شعری با این عبارت پیدا نشد.'))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.only(bottom: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      item['title'] ?? '',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF0F4C5C),
                                      ),
                                    ),
                                    Text(
                                      'سال ${item['year'] ?? ''}',
                                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                                    ),
                                  ],
                                ),
                                const Divider(height: 20),
                                Text(
                                  item['body'] ?? '',
                                  style: const TextStyle(fontSize: 14.5, height: 1.9),
                                ),
                                const Divider(height: 22),
                                Row(
                                  children: [
                                    const Icon(Icons.visibility, size: 17, color: Color(0xFF0F4C5C)),
                                    const SizedBox(width: 4),
                                    Text('${item['views']}', style: const TextStyle(fontSize: 12)),
                                    const SizedBox(width: 16),
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          item['likes'] = (item['likes'] ?? 0) + 1;
                                        });
                                      },
                                      child: Row(
                                        children: [
                                          const Icon(Icons.favorite_border, size: 17, color: Colors.redAccent),
                                          const SizedBox(width: 4),
                                          Text('${item['likes']}', style: const TextStyle(fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                    const Spacer(),
                                    TextButton.icon(
                                      onPressed: () {
                                        Clipboard.setData(ClipboardData(text: '${item['title']}\n\n${item['body']}'));
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('متن شعر کپی شد.'),
                                            backgroundColor: Color(0xFF0F4C5C),
                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.copy, size: 17),
                                      label: const Text('کپی شعر'),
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