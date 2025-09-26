import 'package:flutter/material.dart';

class ExcludeSemanticsExamples extends StatelessWidget {
  const ExcludeSemanticsExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ExcludeSemantics Examples')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // المثال الأول: إخفاء الأيقونة المكررة
          Card(
            child: ListTile(
              leading: ExcludeSemantics(
                // الأيقونة مخفية من قارئ الشاشة لأن النص يوضح المعنى
                child: Icon(Icons.phone),
              ),
              title: Text('Call Technical Support'),
              subtitle: Text('Tap to call'),
              onTap: () {},
            ),
          ),

          SizedBox(height: 20),

          // المثال الثاني: إخفاء عناصر الزينة
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                ExcludeSemantics(
                  // خط الزينة مخفي من قارئ الشاشة
                  child: Container(
                    height: 2,
                    width: 50,
                    color: Colors.blue,
                    margin: EdgeInsets.only(bottom: 10),
                  ),
                ),
                Text(
                  'Important Message',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text('This text is important for the user'),
              ],
            ),
          ),

          SizedBox(height: 20),

          // المثال الثالث: استخدام excluding parameter
          Card(
            child: Column(
              children: [
                ListTile(
                  title: Text('App Settings'),
                  trailing: Icon(Icons.settings),
                ),
                ExcludeSemantics(
                  excluding: true, // مخفي
                  child: Divider(),
                ),
                ListTile(title: Text('About App'), trailing: Icon(Icons.info)),
              ],
            ),
          ),

          SizedBox(height: 20),

          // المثال الرابع: إخفاء جزء من Chip
          Wrap(
            spacing: 30,
            children: [
              Chip(
                avatar: ExcludeSemantics(
                  // صورة المستخدم مخفية لأن الاسم موضح في النص
                  child: CircleAvatar(child: Text('A')),
                ),
                label: Text('Ahmed Mohamed'),
              ),
              Chip(
                avatar: ExcludeSemantics(child: CircleAvatar(child: Text('S'))),
                label: Text('Sarah Ali'),
              ),
            ],
          ),

          SizedBox(height: 20),

          // المثال الخامس: مقارنة بين مخفي وغير مخفي
          Text(
            'Comparison:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),

          // زر عادي - قارئ الشاشة سيقرأ كل شيء
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.download),
            label: Text('Download File'),
          ),

          SizedBox(height: 10),

          // زر مع إخفاء الأيقونة - قارئ الشاشة سيقرأ النص فقط
          ElevatedButton(
            onPressed: () {},
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(child: Icon(Icons.download)),
                SizedBox(width: 8),
                Text('Download File'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
