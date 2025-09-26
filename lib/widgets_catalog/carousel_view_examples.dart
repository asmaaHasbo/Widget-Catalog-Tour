import 'package:flutter/material.dart';

class CarouselViewExamples extends StatelessWidget {
  CarouselViewExamples({super.key});

  // متحكم للـ carousel
  final CarouselController _controller = CarouselController();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _buildUncontainedExample(),
        SizedBox(height: 10),
        _buildMultiBrowseExample(),
        SizedBox(height: 10),
        _buildHeroExample(),
        SizedBox(height: 10),
        _buildFullScreenExample(context),
      ],
    );
  }

  // مثال Uncontained Layout - جميع العناصر بنفس الحجم
  Widget _buildUncontainedExample() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Uncontained Layout - Default',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: CarouselView(
            // متحكم للـ carousel - يحدد العنصر الأولي
            controller: _controller,
            // المسافة حول كل عنصر
            padding: EdgeInsets.symmetric(horizontal: 16),
            // لون الخلفية لكل عنصر
            backgroundColor: Colors.blue[50],
            // ارتفاع الظل لكل عنصر
            elevation: 4.0,
            // شكل كل عنصر
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            // لون التمييز عند الضغط أو التحويم
            overlayColor: WidgetStateProperty.all(
              Colors.blue.withValues(alpha: .1),
            ),
            // تفعيل الانطباق على العناصر (snap to items)
            itemSnapping: true,
            // الحد الأدنى لحجم العنصر عند الانضغاط
            shrinkExtent: 10.0,
            // اتجاه التمرير (أفقي أو عمودي)
            scrollDirection: Axis.horizontal,
            // عكس اتجاه التمرير
            reverse: false,
            // وظيفة تستدعى عند النقر على عنصر

            // تفعيل تأثير الرش عند الضغط
            enableSplash: true,
            // ارتفاع كل عنصر - مطلوب في النوع العادي
            itemExtent: 200.0,
            // قائمة العناصر
            children: List.generate(
              8,
              (index) => Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[(index % 9 + 1) * 100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image, size: 40, color: Colors.white),
                      SizedBox(height: 8),
                      Text(
                        'Item ${index + 1}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // مثال Multi-browse Layout - أحجام متنوعة (كبير، متوسط، صغير)
  Widget _buildMultiBrowseExample() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Multi-browse Layout - Different Sizes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 170,
          child: CarouselView.weighted(
            // الأوزان لكل عنصر مرئي - [كبير، متوسط، صغير]
            flexWeights: const [3, 2, 1],
            // تحديد ما إذا كانت العناصر المنهارة يمكن أن تتوسع للحجم الأقصى
            consumeMaxWeight: true,
            // المسافة حول العناصر
            padding: EdgeInsets.symmetric(horizontal: 12),
            // لون الخلفية
            backgroundColor: const Color.fromARGB(255, 252, 246, 240),
            // ارتفاع الظل
            // elevation: 6.0,
            // شكل العناصر
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            // تفعيل الانطباق
            itemSnapping: true,
            // اتجاه التمرير
            scrollDirection: Axis.horizontal,
            // وظيفة النقر
            onTap: (int index) {
              print('Tapped on multi-browse item ${index + 1}');
            },
            // قائمة العناصر
            children: List.generate(
              5,
              (index) => Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange[(index % 9 + 1) * 100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_library, size: 50, color: Colors.white),
                    SizedBox(height: 12),
                    Text(
                      'Photo ${index + 1}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // مثال Hero Layout - عنصر كبير وعنصر صغير
  Widget _buildHeroExample() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Hero Layout - Large and Small Items',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: CarouselView.weighted(
            // الأوزان - عنصر كبير وعنصر صغير
            //4 to 1
            flexWeights: const [4, 1],
            // المسافة
            padding: EdgeInsets.all(12),
            // لون الخلفية
            backgroundColor: Colors.green[50],
            // ارتفاع الظل
            // elevation: 8.0,
            // الشكل
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            // تفعيل الانطباق
            itemSnapping: true,
            // الحد الأدنى للانضغاط
            shrinkExtent: 15.0,
            // قائمة العناصر
            children: List.generate(
              6,
              (index) => Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.green[400]!, Colors.teal[600]!],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.landscape, size: 60, color: Colors.white),
                    SizedBox(height: 16),
                    Text(
                      'Hero ${index + 1}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // مثال Full Screen Layout - ملء الشاشة بالكامل
  Widget _buildFullScreenExample(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Full Screen Layout',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: CarouselView(
            // ملء العرض الكامل للشاشة
            itemExtent: MediaQuery.of(context).size.width,
            // اتجاه أفقي
            scrollDirection: Axis.horizontal,
            // بدون مسافات خارجية
            padding: EdgeInsets.zero,
            // تفعيل الانطباق القوي
            itemSnapping: true,
            // بدون انضغاط
            shrinkExtent: 0.0,
            // قائمة العناصر
            children: List.generate(
              5,
              (index) => Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.deepPurple[300]!, Colors.deepPurple[700]!],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fullscreen, size: 80, color: Colors.white),
                    SizedBox(height: 24),
                    Text(
                      'Full Screen ${index + 1}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void dispose() {
    _controller.dispose();
    dispose();
  }
}
