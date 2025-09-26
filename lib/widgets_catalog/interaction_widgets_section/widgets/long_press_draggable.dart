// ignore_for_file: avoid_print

import 'package:flutter/material.dart';

class LongPressDraggableExample extends StatefulWidget {
  const LongPressDraggableExample({super.key});

  @override
  _LongPressDraggableExampleState createState() =>
      _LongPressDraggableExampleState();
}

class _LongPressDraggableExampleState extends State<LongPressDraggableExample> {
  String _dropMessage = "اسحب المربع هنا";

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // العنصر القابل للسحب
        LongPressDraggable<String>(
          // data: البيانات التي يتم نقلها إلى DragTarget عند الإفلات
          data: "تم سحب المربع!",
          // feedback: الويدجت الذي يظهر أثناء السحب
          feedback: Container(
            width: 100,
            height: 100,
            color: Colors.blue.withValues(alpha: .7),
            child: Center(
              child: Text("يتم السحب", style: TextStyle(color: Colors.white)),
            ),
          ),
          // onDragStarted: callback عند بدء السحب
          onDragStarted: () {
            print("بدأ السحب");
          },
          // onDragEnd: callback عند انتهاء السحب
          onDragEnd: (details) {
            print("انتهى السحب، تم الإفلات: ${details.wasAccepted}");
          },
          // onDragUpdate: callback أثناء تحرك العنصر
          onDragUpdate: (details) {
            // print("تحديث السحب: ${details.offset}");
          },
          // maxSimultaneousDrags: الحد الأقصى لعدد العناصر المسحوبة
          // maxSimultaneousDrags: 1,
          // child: الويدجت الذي يظهر في المكان الأصلي
          child: Container(
            width: 100,
            height: 100,
            color: Colors.blue,
            child: Center(
              child: Text("اضغط مطولًا", style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
        SizedBox(height: 50),
        // منطقة الإفلات
        DragTarget<String>(
          onAcceptWithDetails: (data) {
            setState(() {
              _dropMessage = data as String; 
            });
          },
          builder: (context, candidateData, rejectedData) {
            return Container(
              width: 200,
              height: 100,
              color: Colors.grey[300],
              child: Center(child: Text(_dropMessage)),
            );
          },
        ),
      ],
    );
  }
}
