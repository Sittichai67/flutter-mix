import 'package:flutter/material.dart';

class MixScreen extends StatelessWidget {
  final List<String> items = List.generate(100, (i) => 'Item number $i');

  MixScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Grid & List View 6712732128',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: Colors.indigo.shade700,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 16.0, top: 12.0, right: 16.0, bottom: 6.0),
              child: Text(
                'My Grid View',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4, // ปรับลดเหลือ 4 ช่องเพื่อให้กินพื้นที่แนวตั้งน้อยลงไปอีกครับ
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
                childAspectRatio: 2.2, // เพิ่มอัตราส่วนให้กล่องแบนและเตี้ยลง
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      colors: [Colors.indigo.shade400, Colors.indigo.shade600],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {},
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Row( // เปลี่ยนเป็น Row เพื่อประหยัดพื้นที่แนวตั้ง
                          children: [
                            const Icon(
                              Icons.dashboard_customize_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Item $index',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const Padding(
              padding: EdgeInsets.only(left: 16.0, top: 14.0, right: 16.0, bottom: 6.0),
              child: Text(
                'My List View',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 6), // ลดระยะห่างระหว่างการ์ด
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.12),
                      width: 1,
                    ),
                  ),
                  child: ListTile(
                    dense: true, // บีบความสูงของ ListTile ให้ผอมลง
                    visualDensity: const VisualDensity(vertical: -2), // สั่งบีบพื้นที่แนวตั้งเพิ่มอีก
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                    leading: CircleAvatar(
                      radius: 12, // ย่อขนาดวงกลม
                      backgroundColor: Colors.blueAccent.withValues(alpha: 0.1),
                      child: const Icon(Icons.label, color: Colors.blueAccent, size: 12),
                    ),
                    title: Text(
                      items[index],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 10,
                      color: Colors.grey,
                    ),
                    onTap: () {},
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}