import 'package:flutter/material.dart';

class SimpleReorderableListView extends StatefulWidget {
  const SimpleReorderableListView({super.key});

  @override
  _SimpleReorderableListViewState createState() =>
      _SimpleReorderableListViewState();
}

class _SimpleReorderableListViewState extends State<SimpleReorderableListView> {
  List<String> items = ['Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5'];

  @override
  Widget build(BuildContext context) {
    return ReorderableListView(
      // قائمة العناصر - كل عنصر يحتاج key فريد
      children: items.map((item) {
        return ListTile(
          // مفتاح فريد ضروري لكل عنصر
          key: ValueKey(item),
          title: Text(item),
          subtitle: Text('Drag to reorder'),
        );
      }).toList(),

      // دالة إعادة الترتيب - تُستدعى عند تحريك العنصر
      onReorder: (int oldIndex, int newIndex) {
        setState(() {
          // تصحيح المؤشر إذا لزم الأمر
          if (newIndex > oldIndex) {
            newIndex -= 1;
          }

          // نقل العنصر من الموضع القديم للجديد
          final String item = items.removeAt(oldIndex);
          items.insert(newIndex, item);
        });
      },
    );
  }
}
