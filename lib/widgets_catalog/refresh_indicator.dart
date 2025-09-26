import 'package:flutter/material.dart';

class SimpleRefreshIndicator extends StatefulWidget {
  const SimpleRefreshIndicator({super.key});

  @override
  _SimpleRefreshIndicatorState createState() => _SimpleRefreshIndicatorState();
}

class _SimpleRefreshIndicatorState extends State<SimpleRefreshIndicator> {
  List<String> items = ['Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5'];
  
  // دالة التحديث - تُستدعى عند السحب للأسفل
  Future<void> _refreshData() async {
    // محاكاة تحميل البيانات لمدة ثانيتين
    await Future.delayed(Duration(seconds: 2));
    
    setState(() {
      // تحديث البيانات
      items = List.generate(9, (index) => 'New Item ${index + 1}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      // الدالة التي تُستدعى عند التحديث
      onRefresh: _refreshData,
      
      // القائمة القابلة للتمرير
      child: ListView.builder(
        // ضروري للسماح بالتحديث حتى لو كان المحتوى قليل
        physics: AlwaysScrollableScrollPhysics(),
        
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.star),
            title: Text(items[index]),
            subtitle: Text('This is item number ${index + 1}'),
          );
        },
      ),
    );
  }
}