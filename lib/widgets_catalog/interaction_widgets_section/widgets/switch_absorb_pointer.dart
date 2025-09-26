import 'package:flutter/material.dart';

class SimpleAbsorbPointer extends StatefulWidget {
  const SimpleAbsorbPointer({super.key});

  @override
  _SimpleAbsorbPointerState createState() => _SimpleAbsorbPointerState();
}

class _SimpleAbsorbPointerState extends State<SimpleAbsorbPointer> {
  bool isDisabled = false;
  int buttonClicks = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // مفتاح للتحكم في التفعيل/التعطيل
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Disable buttons: '),
            Switch(
              value: isDisabled,
              onChanged: (value) {
                setState(() {
                  isDisabled = value;
                });
              },
            ),
          ],
        ),

        SizedBox(height: 20),

        // لازم  تكون الأزرار داخل AbsorbPointer
        AbsorbPointer(
          // هل يتم امتصاص/منع اللمس
          absorbing: isDisabled,

          // الأزرار التي ستتأثر بالتعطيل
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    buttonClicks++;
                  });
                },
                child: Text('Click Me'),
              ),
            ],
          ),
        ),

        SizedBox(height: 20),

        // عرض عدد النقرات
        Text('Button clicks: $buttonClicks', style: TextStyle(fontSize: 18)),

        SizedBox(height: 10),

        Text(
          isDisabled ? 'Buttons are DISABLED' : 'Buttons are ACTIVE',
          style: TextStyle(
            fontSize: 16,
            color: isDisabled ? Colors.red : Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
