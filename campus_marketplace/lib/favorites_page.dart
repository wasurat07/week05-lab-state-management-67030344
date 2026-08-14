import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/favorites_model.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  // ฟังก์ชันแสดง Dialog ยืนยันการล้างข้อมูล
  void _showClearConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('ยืนยันการล้างรายการโปรด'),
          content: const Text('คุณต้องการลบรายการโปรดทั้งหมดใช่หรือไม่?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('ยกเลิก'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                // ใช้ context.read เพื่อเรียกเมธอด clear()
                context.read<FavoritesModel>().clear();
                Navigator.pop(dialogContext);
              },
              child: const Text('ล้างทั้งหมด'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // ใช้ context.watch เพื่อดึงข้อมูลและคอยฟังการเปลี่ยนแปลงของ State
    final favorites = context.watch<FavoritesModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการโปรด'),
        actions: [
          // แสดงปุ่มล้างรายการเฉพาะเมื่อมีรายการโปรดอย่างน้อย 1 รายการ
          if (favorites.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              tooltip: 'ล้างรายการโปรดทั้งหมด',
              onPressed: () => _showClearConfirmDialog(context),
            ),
        ],
      ),
      body: favorites.items.isEmpty
          ? const Center(
              child: Text('ยังไม่มีรายการที่บันทึกไว้'),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: favorites.items.length,
                    itemBuilder: (context, index) {
                      final item = favorites.items[index];
                      return ListTile(
                        title: Text(item.title),
                        subtitle: Text('฿${item.price.toStringAsFixed(0)}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            context.read<FavoritesModel>().remove(item);
                          },
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.grey[200],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'รวมทั้งหมด (${favorites.itemCount} รายการ):',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '฿${favorites.totalValue.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}