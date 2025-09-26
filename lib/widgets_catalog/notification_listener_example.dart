
import 'package:flutter/material.dart';

class SimpleNotificationListener extends StatefulWidget {
  const SimpleNotificationListener({super.key});

  @override
  _SimpleNotificationListenerState createState() => _SimpleNotificationListenerState();
}

class _SimpleNotificationListenerState extends State<SimpleNotificationListener> {
  String scrollStatus = 'Not scrolling';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // عرض حالة التمرير
        Container(
          padding: EdgeInsets.all(16),
          color: Colors.blue[100],
          width: double.infinity,
          child: Text(
            scrollStatus,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        
        Expanded(
          child: NotificationListener<ScrollNotification>(
            // دالة تستدعى عند حدوث تمرير
            onNotification: (ScrollNotification notification) {
              if (notification is ScrollStartNotification) {
                setState(() {
                  scrollStatus = 'Started scrolling';
                });
              } else if (notification is ScrollEndNotification) {
                setState(() {
                  scrollStatus = 'Stopped scrolling';
                });
              }
              
              // false = السماح للإشعار بالانتشار للمستمعين الآخرين
              return false;
            },
            
            // القائمة القابلة للتمرير
            child: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  title: Text('Item ${index + 1}'),
                  subtitle: Text('This is item number ${index + 1}'),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
// import 'package:flutter/material.dart';

// class NotificationListenerExample extends StatefulWidget {
//   const NotificationListenerExample({super.key});

//   @override
//   _NotificationListenerExampleState createState() => _NotificationListenerExampleState();
// }

// class _NotificationListenerExampleState extends State<NotificationListenerExample> {
//   String _scrollInfo = 'Scroll to see notifications';
//   double _scrollProgress = 0.0;
//   final bool _isScrollingUp = false;
//   int _notificationCount = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // لوحة معلومات التمرير
//         Container(
//           padding: EdgeInsets.all(16),
//           color: Colors.blue[50],
//           child: Column(
//             children: [
//               Text(
//                 'Scroll Information Panel',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blue[700],
//                 ),
//               ),
//               SizedBox(height: 10),
//               Text(
//                 _scrollInfo,
//                 style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 10),
//               // شريط التقدم
//               LinearProgressIndicator(
//                 value: _scrollProgress,
//                 backgroundColor: Colors.grey[300],
//                 valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
//               ),
//               SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Text('Direction: ${_isScrollingUp ? 'Up ⬆️' : 'Down ⬇️'}'),
//                   Text('Notifications: $_notificationCount'),
//                 ],
//               ),
//             ],
//           ),
//         ),
        
//         Expanded(
//           child: NotificationListener<ScrollNotification>(
//             // دالة معالجة الإشعارات - تستدعى عند حدوث تمرير
//             onNotification: (ScrollNotification notification) {
//               setState(() {
//                 _notificationCount++;
                
//                 // حساب نسبة التقدم في التمرير
//                 if (notification.metrics.maxScrollExtent > 0) {
//                   _scrollProgress = notification.metrics.pixels / 
//                                   notification.metrics.maxScrollExtent;
//                 }
                
//                 // تحديد اتجاه التمرير
//                 // _isScrollingUp = notification.scrollDelta != null && 
//                 //                notification.scrollDelta! < 0;
//               });

//               // التعامل مع أنواع مختلفة من إشعارات التمرير
//               if (notification is ScrollStartNotification) {
//                 setState(() {
//                   _scrollInfo = 'Scroll started at position: ${notification.metrics.pixels.toStringAsFixed(1)}';
//                 });
//               } else if (notification is ScrollUpdateNotification) {
//                 setState(() {
//                   _scrollInfo = 'Scrolling... Position: ${notification.metrics.pixels.toStringAsFixed(1)} / ${notification.metrics.maxScrollExtent.toStringAsFixed(1)}';
//                 });
//               } else if (notification is ScrollEndNotification) {
//                 setState(() {
//                   _scrollInfo = 'Scroll ended at position: ${notification.metrics.pixels.toStringAsFixed(1)}';
//                 });
//               } else if (notification is OverscrollNotification) {
//                 setState(() {
//                   _scrollInfo = 'Overscrolling! Velocity: ${notification.velocity.toStringAsFixed(1)}';
//                 });
//               }
              
//               // إرجاع false يعني أن الإشعار سيستمر في الانتشار للمستمعين الآخرين
//               // إرجاع true يعني إيقاف انتشار الإشعار
//               return false;
//             },
            
//             // الـ widget الفرعي الذي سيتم الاستماع لإشعاراته
//             child: CustomScrollView(
//               slivers: [
//                 // رأس ثابت
//                 SliverToBoxAdapter(
//                   child: Container(
//                     height: 100,
//                     margin: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.purple, Colors.blue],
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Center(
//                       child: Text(
//                         'NotificationListener Demo',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
                
//                 // قائمة العناصر
//                 SliverList(
//                   delegate: SliverChildBuilderDelegate(
//                     (context, index) {
//                       return Container(
//                         margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//                         child: Card(
//                           elevation: 3,
//                           child: ListTile(
//                             leading: CircleAvatar(
//                               backgroundColor: Colors.primaries[index % Colors.primaries.length],
//                               child: Text(
//                                 '${index + 1}',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                             title: Text('Item ${index + 1}'),
//                             subtitle: Text('This is item number ${index + 1}'),
//                             trailing: IconButton(
//                               icon: Icon(Icons.info),
//                               onPressed: () {
//                                 // إرسال إشعار مخصص
//                                 CustomNotification('Info button tapped for item ${index + 1}')
//                                     .dispatch(context);
//                               },
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                     childCount: 50,
//                   ),
//                 ),
                
//                 // تذييل
//                 SliverToBoxAdapter(
//                   child: Container(
//                     height: 80,
//                     margin: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(color: Colors.grey[300]!),
//                     ),
//                     child: Center(
//                       child: Text(
//                         'End of list - Scroll up to see more notifications',
//                         style: TextStyle(
//                           color: Colors.grey[600],
//                           fontSize: 16,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
        
//         // مستمع إضافي للإشعارات المخصصة
//         NotificationListener<CustomNotification>(
//           // معالجة الإشعارات المخصصة
//           onNotification: (CustomNotification notification) {
//             // إظهار رسالة عند الضغط على أيقونة المعلومات
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(notification.message),
//                 duration: Duration(seconds: 2),
//                 backgroundColor: Colors.green,
//               ),
//             );
            
//             // إرجاع true لإيقاف انتشار هذا الإشعار
//             return true;
//           },
          
//           // هذا الـ child فارغ لأن المستمع فقط للإشعارات المخصصة
//           child: SizedBox.shrink(),
//         ),
//       ],
//     );
//   }
// }

// // إنشاء فئة إشعار مخصصة
// class CustomNotification extends Notification {
//   final String message;
  
//   CustomNotification(this.message);
// }

