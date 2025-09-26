// ignore_for_file: avoid_print

import 'package:flutter/material.dart';

class InteractiveViewerExample extends StatelessWidget {
  InteractiveViewerExample({super.key});

  // المتحكم لتتبع التحويلات (التكبير والسحب)
  final TransformationController _controller = TransformationController();

  void dispose() {
    _controller.dispose();
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      // المتحكم للتحكم في السحب والتكبير
      transformationController: _controller,
      // minScale: أصغر مقياس للتصغير
      minScale: 0.5,
      // maxScale: أكبر مقياس للتكبير
      maxScale: 4.0,
      // panEnabled: تمكين السحب
      panEnabled: true,
      // scaleEnabled: تمكين التكبير/التصغير
      scaleEnabled: true,
      // boundaryMargin: هامش للسماح بالسحب خارج حدود الشاشة
      boundaryMargin: EdgeInsets.all(100.0),
      // onInteractionUpdate: تتبع تحديثات السحب والتكبير
      onInteractionUpdate: (ScaleUpdateDetails details) {
        // طباعة موقع السحب (translation) بناءً على التحويل
        // print('موقع السحب: ${_controller.value.getTranslation()}');
      },
      // onInteractionEnd: عند انتهاء السحب
      onInteractionEnd: (ScaleEndDetails details) {
        // يمكنك تعديل موقع المحتوى هنا إذا أردتِ
        // print('انتهاء السحب');
      },
      // child: الصورة التي سيتم جعلها تفاعلية
      child: Image.network(
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVzZnX4ixwz9JmnUaYFI44hQTWAYjE4MVEOg&s',
        fit: BoxFit.contain,
      ),
    );
  }
}
