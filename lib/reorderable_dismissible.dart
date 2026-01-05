import 'package:flutter/material.dart';

void main() {
  runApp(const DessertShopApp());
}

class DessertShopApp extends StatelessWidget {
  const DessertShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ร้านขนม',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const ReorderableDismissibleList(),
    );
  }
}

class Dessert {
  final String id;
  final String name;
  final String shop;
  final String emoji;
  final Color color;
  final String category;

  Dessert({
    required this.id,
    required this.name,
    required this.shop,
    required this.emoji,
    required this.color,
    required this.category,
  });
}

class ReorderableDismissibleList extends StatefulWidget {
  const ReorderableDismissibleList({super.key});

  @override
  State<ReorderableDismissibleList> createState() => _ReorderableDismissibleListState();
}

class _ReorderableDismissibleListState extends State<ReorderableDismissibleList> {
  final List<Dessert> _allDesserts = [
    Dessert(
      id: '1',
      name: 'เค้กช็อกโกแลต',
      shop: 'Sweet Bakery',
      emoji: '🍰',
      color: Colors.brown.shade300,
      category: 'เค้ก',
    ),
    Dessert(
      id: '2',
      name: 'มาการอง',
      shop: 'Paris Patisserie',
      emoji: '🧁',
      color: Colors.pink.shade300,
      category: 'ขนม',
    ),
    Dessert(
      id: '3',
      name: 'โดนัท',
      shop: 'Donut House',
      emoji: '🍩',
      color: Colors.orange.shade300,
      category: 'ขนม',
    ),
    Dessert(
      id: '4',
      name: 'ไอศกรีม',
      shop: 'Ice Cream Paradise',
      emoji: '🍨',
      color: Colors.blue.shade300,
      category: 'เย็น',
    ),
    Dessert(
      id: '5',
      name: 'คุกกี้',
      shop: 'Cookie Corner',
      emoji: '🍪',
      color: Colors.amber.shade300,
      category: 'ขนม',
    ),
    Dessert(
      id: '6',
      name: 'ครัวซองต์',
      shop: 'Bread & Butter',
      emoji: '🥐',
      color: Colors.yellow.shade300,
      category: 'เบเกอรี่',
    ),
    Dessert(
      id: '7',
      name: 'เค้กสตรอว์เบอร์รี่',
      shop: 'Sweet Bakery',
      emoji: '🍓',
      color: Colors.red.shade300,
      category: 'เค้ก',
    ),
    Dessert(
      id: '8',
      name: 'ป๊อปคอร์น',
      shop: 'Snack Corner',
      emoji: '🍿',
      color: Colors.orange.shade200,
      category: 'ขนม',
    ),
  ];

  List<String> _categories = ['ทั้งหมด', 'ขนม', 'เค้ก', 'เย็น', 'เบเกอรี่'];
  String _selectedCategory = 'ทั้งหมด';

  List<Dessert> get _filteredDesserts {
    if (_selectedCategory == 'ทั้งหมด') {
      return _allDesserts;
    }
    return _allDesserts.where((d) => d.category == _selectedCategory).toList();
  }

  void _onReorderInFiltered(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      
      // ใช้ _filteredDesserts เพื่อหาตำแหน่งจริง
      final movedDessert = _filteredDesserts[oldIndex];
      final targetDessert = _filteredDesserts[newIndex];
      
      final realOldIndex = _allDesserts.indexOf(movedDessert);
      final realNewIndex = _allDesserts.indexOf(targetDessert);
      
      // ลบออกจากตำแหน่งเดิมและใส่ในตำแหน่งใหม่
      _allDesserts.removeAt(realOldIndex);
      
      // หาตำแหน่งใหม่อีกครั้งหลังจากลบ (เพราะ index อาจเปลี่ยน)
      final newRealIndex = _allDesserts.indexOf(targetDessert);
      if (realOldIndex < realNewIndex) {
        // ถ้าลากลงมา ให้วางหลัง target
        _allDesserts.insert(newRealIndex + 1, movedDessert);
      } else {
        // ถ้าลากขึ้นไป ให้วางก่อน target
        _allDesserts.insert(newRealIndex, movedDessert);
      }
    });
  }

  void _onCategoryReorder(int oldIndex, int newIndex) {
    setState(() {
      // ห้ามย้าย "ทั้งหมด" (index 0) และห้ามย้ายไปที่ตำแหน่ง 0
      if (oldIndex == 0 || newIndex == 0) return;
      
      if (newIndex > oldIndex) newIndex -= 1;
      final category = _categories.removeAt(oldIndex);
      _categories.insert(newIndex, category);
    });
  }

  void _onDismissed(int index) {
    final dessert = _filteredDesserts[index];
    final originalIndex = _allDesserts.indexOf(dessert);
    
    setState(() {
      _allDesserts.removeAt(originalIndex);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('ลบ ${dessert.name} แล้ว'),
        action: SnackBarAction(
          label: 'เลิกทำ',
          onPressed: () {
            setState(() {
              _allDesserts.insert(originalIndex, dessert);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ร้านขนม'),
        backgroundColor: Colors.pink.shade100,
      ),
      body: Column(
        children: [
          // Category Menu Bar (Reorderable)
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ReorderableListView.builder(
              scrollDirection: Axis.horizontal,
              buildDefaultDragHandles: false,
              itemCount: _categories.length,
              onReorder: _onCategoryReorder,
              proxyDecorator: (child, index, animation) {
                return Material(
                  elevation: 6,
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  child: child,
                );
              },
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                
                return Padding(
                  key: ValueKey(category),
                  padding: EdgeInsets.only(
                    left: index == 0 ? 16 : 4,
                    right: index == _categories.length - 1 ? 16 : 4,
                  ),
                  child: ReorderableDragStartListener(
                    index: index,
                    enabled: index != 0, // ห้ามลาก "ทั้งหมด"
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.pink : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (index != 0)
                              Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Icon(
                                  Icons.drag_indicator,
                                  size: 16,
                                  color: isSelected ? Colors.white : Colors.grey.shade600,
                                ),
                              ),
                            Text(
                              category,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey.shade800,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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
          ),
          
          // Dessert List
          Expanded(
            child: ReorderableListView.builder(
              padding: const EdgeInsets.all(16),
              buildDefaultDragHandles: false,
              itemCount: _filteredDesserts.length,
              onReorder: _onReorderInFiltered,
              
              itemBuilder: (context, index) {
                final dessert = _filteredDesserts[index];
                
                return Dismissible(
                  key: ValueKey(dessert.id),
                  direction: DismissDirection.endToStart,
                  
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  
                  onDismissed: (_) => _onDismissed(index),
                  
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ReorderableDragStartListener(
                            index: index,
                            child: const Icon(Icons.drag_handle, color: Colors.grey),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: dessert.color,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                dessert.emoji,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                        ],
                      ),
                      title: Text(
                        dessert.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('${dessert.shop} • ${dessert.category}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _onDismissed(index),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}