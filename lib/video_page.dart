import 'package:flutter/material.dart';
import 'app_store.dart';

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7F8),
        appBar: AppBar(
          title: const Text(
            'ویدیوهای جلسات',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF0F4C5C),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: AnimatedBuilder(
          animation: store,
          builder: (context, _) {
            if (store.videos.isEmpty) {
              return const Center(child: Text('هنوز ویدیویی ثبت نشده است.'));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: store.videos.length,
              itemBuilder: (context, index) {
                final item = store.videos[index];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 14),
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
                              child: Icon(Icons.play_arrow, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['title'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0F4C5C),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'سال انتشار: ${item['year'] ?? ''}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 22),
                        // نوار زنده بازدید، لایک و دانلود
                        Row(
                          children: [
                            const Icon(Icons.visibility, size: 18, color: Color(0xFF0F4C5C)),
                            const SizedBox(width: 4),
                            Text('${item['views'] ?? 0}', style: const TextStyle(fontSize: 13)),
                            const SizedBox(width: 18),
                            InkWell(
                              onTap: () => store.recordLike(item),
                              child: Row(
                                children: [
                                  const Icon(Icons.favorite_border, size: 18, color: Colors.redAccent),
                                  const SizedBox(width: 4),
                                  Text('${item['likes'] ?? 0}', style: const TextStyle(fontSize: 13)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 18),
                            InkWell(
                              onTap: () {
                                store.recordDownload(item);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('شمارش دانلود ثبت شد (پس از اتصال هاست فایل دانلود می‌شود).'),
                                    backgroundColor: Color(0xFF0F4C5C),
                                  ),
                                );
                              },
                              child: Row(
                                children: [
                                  const Icon(Icons.download, size: 18, color: Color(0xFF2F855A)),
                                  const SizedBox(width: 4),
                                  Text('${item['downloads'] ?? 0}', style: const TextStyle(fontSize: 13)),
                                ],
                              ),
                            ),
                            const Spacer(),
                            ElevatedButton.icon(
                              onPressed: () {
                                store.recordView(item);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('یک بازدید ثبت شد (پخش‌کننده ویدیو در مرحله بعد اضافه می‌شود).'),
                                    backgroundColor: Color(0xFF0F4C5C),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.play_circle_outline, size: 18),
                              label: const Text('پخش'),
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
            );
          },
        ),
      ),
    );
  }
}