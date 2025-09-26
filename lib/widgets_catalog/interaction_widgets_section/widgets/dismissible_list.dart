import 'package:flutter/material.dart';

class DismissibleSimpleMedium extends StatefulWidget {
  const DismissibleSimpleMedium({super.key});

  @override
  _DismissibleSimpleMediumState createState() => _DismissibleSimpleMediumState();
}

class _DismissibleSimpleMediumState extends State<DismissibleSimpleMedium> {
  List<String> tasks = [
    'Complete Flutter project',
    'Review code changes',
    'Update documentation',
    'Fix reported bugs',
    'Prepare presentation',
    'Test new features',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // رأس التطبيق
        Container(
          padding: EdgeInsets.all(16),
          color: Colors.blue[100],
          child: Row(
            children: [
              Icon(Icons.task_alt, color: Colors.blue),
              SizedBox(width: 8),
              Text(
                'Task Manager - ${tasks.length} tasks',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // القائمة
        Expanded(
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return Dismissible(
                // مفتاح فريد لكل مهمة - ضروري
                key: ValueKey(tasks[index]),

                // اتجاه السحب المسموح - أفقي (يمين ويسار)
                direction: DismissDirection.horizontal,

                // خلفية عند السحب لليمين (إنجاز المهمة)
                background: Container(
                  color: Colors.green,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.only(left: 20),
                  child: Row(
                    children: [
                      Icon(Icons.check, color: Colors.white, size: 30),
                      SizedBox(width: 8),
                      Text(
                        'Complete',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // خلفية عند السحب لليسار (حذف المهمة)
                secondaryBackground: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.delete, color: Colors.white, size: 30),
                    ],
                  ),
                ),

                // تحديد مدى السحب المطلوب للحذف
                dismissThresholds: {
                  DismissDirection.startToEnd: 0.4, // يمين - إنجاز
                  DismissDirection.endToStart: 0.3,  // يسار - حذف
                },

                // مدة الحركة
                movementDuration: Duration(milliseconds: 200),

                // تأكيد الحذف للمهام الحساسة
                confirmDismiss: (direction) async {
                  if (direction == DismissDirection.endToStart) {
                    // تأكيد الحذف
                    return await showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Delete Task'),
                        content: Text('Are you sure you want to delete this task?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    ) ?? false;
                  }
                  return true; // للإنجاز لا نحتاج تأكيد
                },

                // ما يحدث عند إتمام السحب
                onDismissed: (direction) {
                  final task = tasks[index];
                  
                  setState(() {
                    tasks.removeAt(index);
                  });

                  if (direction == DismissDirection.startToEnd) {
                    // سحب يمين = إنجاز المهمة
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Task completed: $task'),
                        backgroundColor: Colors.green,
                        action: SnackBarAction(
                          label: 'Undo',
                          textColor: Colors.white,
                          onPressed: () {
                            setState(() {
                              tasks.insert(index, task);
                            });
                          },
                        ),
                      ),
                    );
                  } else {
                    // سحب يسار = حذف المهمة
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Task deleted: $task'),
                        backgroundColor: Colors.red,
                        action: SnackBarAction(
                          label: 'Undo',
                          textColor: Colors.white,
                          onPressed: () {
                            setState(() {
                              tasks.insert(index, task);
                            });
                          },
                        ),
                      ),
                    );
                  }
                },

                // محتوى المهمة
                child: Card(
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: Text('${index + 1}'),
                    ),
                    title: Text(
                      tasks[index],
                      style: TextStyle(fontSize: 16),
                    ),
                    subtitle: Text('Swipe right to complete, left to delete'),
                    trailing: Icon(Icons.drag_handle, color: Colors.grey),
                  ),
                ),
             
             
              );
            },
          ),
        ),

        // رسالة إذا انتهت المهام
        if (tasks.isEmpty)
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.task_alt,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 16),
                  Text(
                    'All tasks completed!',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}


