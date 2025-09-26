// ignore_for_file: avoid_print

import 'package:flutter/material.dart';

// كائن مخصص لتخزين بيانات البطاقة
class CardData {
  final String name;
  final Color color;

  CardData(this.name, this.color);
}

class DragTargetExample extends StatefulWidget {
  const DragTargetExample({super.key});

  @override
  _DragTargetExampleState createState() => _DragTargetExampleState();
}

class _DragTargetExampleState extends State<DragTargetExample> {
  // قائمة البطاقات المتاحة للسحب
  final List<CardData> cards = [
    CardData('Card 1', Colors.red),
    CardData('Card 2', Colors.blue),
    CardData('Card 3', Colors.yellow),
  ];
  // قائمة البطاقات المقبولة في الهدف
  final List<CardData> acceptedCards = [];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // منطقة السحب (Draggable cards)
        Column(
          children: cards
              .map(
                (card) => Draggable<CardData>(
                  data: card,
                  // // feedback: الشكل أثناء السحب
                  feedback: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: card.color.withValues(alpha: .2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        card.name,
                        style: const TextStyle(
                          color: Color.fromARGB(255, 5, 176, 77),
                        ),
                      ),
                    ),
                  ),
                  //  childWhenDragging: الشكل عندما يكون العنصر مسحوبًا
                  childWhenDragging: Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 176, 12, 130),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  // data: البيانات التي سيحملها Draggable (كائن CardData)
                  child: Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: card.color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        card.name,
                        style: const TextStyle(
                          color: Color.fromARGB(255, 16, 99, 5),
                        ),
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        // منطقة الهدف (DragTarget)
        DragTarget<CardData>(
          builder:
              (
                BuildContext context,
                List<CardData?> candidateData,
                List<dynamic> rejectedData,
              ) {
                // // builder: دالة تبني واجهة DragTarget، تأخذ قوائم البيانات المقبولة (candidateData) والمرفوضة (rejectedData)
                bool hasValidCandidate = candidateData.any(
                  (data) =>
                      data != null &&
                      (data.color == Colors.red || data.color == Colors.blue),
                );
                return Container(
                  width: 150,
                  height: 200,
                  decoration: BoxDecoration(
                    color: hasValidCandidate
                        ? Colors.green.withValues(alpha: 0.5)
                        : Colors.grey[300], // تغيير اللون بناءً على قبول السحب
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: acceptedCards.isEmpty
                      ? const Center(child: Text('Drop Red or Blue Cards Here'))
                      : ListView.builder(
                          itemCount: acceptedCards.length,
                          itemBuilder: (context, index) {
                            final card = acceptedCards[index];
                            return Container(
                              margin: const EdgeInsets.all(4),
                              padding: const EdgeInsets.all(8),
                              color: card.color,
                              child: Text(
                                card.name,
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          },
                        ),
                );
              },
          onWillAcceptWithDetails: (DragTargetDetails<CardData> details) {
            // // onWillAcceptWithDetails: تحدد إذا كان سيتم قبول السحب بناءً على البيانات
            final data = details.data;
            // نقبل فقط البطاقات الحمراء أو الزرقاء
            return data.color == Colors.red || data.color == Colors.blue;
          },
          onAcceptWithDetails: (DragTargetDetails<CardData> details) {
            // // onAcceptWithDetails: تُستدعى عند الإفلات الناجح، لمعالجة البيانات
            setState(() {
              acceptedCards.add(
                details.data,
              ); // إضافة البطاقة المقبولة إلى القائمة
              // cards.remove(details.data); // إزالة البطاقة من قائمة السحب
            });
            print(
              'Accepted: ${details.data.name} at position ${details.offset}',
            );
          },
          onLeave: (CardData? data) {
            // // onLeave: تُستدعى عند مغادرة السحب المنطقة
            if (data != null) {
              print('${data.name} left the target area');
            }
          },
          onMove: (DragTargetDetails<CardData> details) {
            // // onMove: تُستدعى أثناء تحرك السحب داخل المنطقة
            print(
              'Moving ${details.data.name} over target at ${details.offset}',
            );
          },
          hitTestBehavior: HitTestBehavior
              .opaque, // // hitTestBehavior: يجعل المنطقة غير شفافة للكشف عن السحب
        ),
      ],
    );
  }
}
