import 'package:flutter/material.dart';

class HeroMove extends StatelessWidget {
  const HeroMove({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          // الانتقال إلى الشاشة الثانية
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SecondScreen()),
          );
        },
        child: Hero(
          // tag: المعرف الفريد الذي يربط بين Hero في الشاشتين
          tag: 'image-hero',
          // transitionOnUserGestures: تفعيل التأثير عند التنقل بإيماءات المستخدم
          transitionOnUserGestures: true,
          // child: الويدجت الذي سيظهر في الشاشة الأولى
          child: Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVzZnX4ixwz9JmnUaYFI44hQTWAYjE4MVEOg&s',
            // صورة صغيرة
            width: 150,
            height: 150,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hero Move')),
      body: Center(
        child: Hero(
          // tag: نفس المعرف لربط هذا Hero مع Hero في الشاشة الأولى
          tag: 'image-hero',
          // transitionOnUserGestures: تفعيل التأثير عند العودة بإيماءات
          transitionOnUserGestures: true,
          // child: الويدجت الذي سيظهر في الشاشة الثانية
          child: Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVzZnX4ixwz9JmnUaYFI44hQTWAYjE4MVEOg&s',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
