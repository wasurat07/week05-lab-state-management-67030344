import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/favorites_model.dart';
import 'models/item.dart';
import 'widgets/item_list_section.dart';
import 'favorites_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Ephemeral State: ตัวแประระดับ Widget สำหรับเก็บคำค้นหา
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesModel>();

    // กรองรายการสินค้าตามคำค้นหา (ไม่สนใจตัวพิมพ์เล็ก-ใหญ่)
    final filteredCatalog = catalog.where((item) {
      return item.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Marketplace'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesPage()),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text(
                '${favorites.itemCount}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ช่องค้นหาสินค้า (Search Box)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหาสินค้า...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onChanged: (value) {
                // เรียก setState เพื่อให้ Rebuild หน้าจอใหม่ตามคำค้นหา
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          // แสดงรายการสินค้าที่ผ่านการกรองแล้ว
          Expanded(
            child: SingleChildScrollView(
              child: ItemListSection(catalog: filteredCatalog),
            ),
          ),
        ],
      ),
    );
  }
}