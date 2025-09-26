import 'package:flutter/material.dart';

class DraggableSheetExamples extends StatelessWidget {
  const DraggableSheetExamples({super.key});
  // متحكم للـ DraggableScrollableSheet

  @override
  Widget build(BuildContext context) {
    return _buildSimpleExample();
  }
}

// مثال بسيط على DraggableSheet
Widget _buildSimpleExample() {
  return SizedBox(
    child: Stack(
      children: [
        // المحتوى الأساسي في الخلفية
        Container(
          // height: 300,
          color: Colors.blue[50],
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map, size: 100, color: Colors.blue[300]),
                SizedBox(height: 20),
                Text(
                  'Main Content Area',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Drag the sheet from bottom up',
                  style: TextStyle(fontSize: 16, color: Colors.blue[600]),
                ),
              ],
            ),
          ),
        ),

        // الـ DraggableScrollableSheet
        SizedBox(
          // height: 400,
          child: DraggableScrollableSheet(
            // expand: false,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // مقبض السحب
                    Container(
                      width: 50,
                      height: 5,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    // المحتوى القابل للتمرير
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: 15,
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue[100],
                              child: Text('${index + 1}'),
                            ),
                            title: Text('Item ${index + 1}'),
                            subtitle: Text('This is item number ${index + 1}'),
                            trailing: Icon(Icons.arrow_forward_ios),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
