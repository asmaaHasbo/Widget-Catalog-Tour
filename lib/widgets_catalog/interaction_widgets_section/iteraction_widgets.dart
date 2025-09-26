import 'package:flutter/material.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/widgets/dismissible_list.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/widgets/drag_target.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/widgets/hero_move.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/widgets/interactive_viewer.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/widgets/long_press_draggable.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/widgets/switch_absorb_pointer.dart';

class InteractionWidgets extends StatefulWidget {
  const InteractionWidgets({super.key});

  @override
  State<InteractionWidgets> createState() => _InteractionWidgetsState();
}

class _InteractionWidgetsState extends State<InteractionWidgets> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      //عدد ال taps
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 5,
          bottom: TabBar(
            isScrollable: true,
            //--------مقيش مسافه في الاول 
            tabAlignment: TabAlignment.start,
            // labelPadding: EdgeInsetsDirectional.only(start: 0),
            //------ اسامي ال  taps
            tabs: [
              Tab(text: 'Hero Move'),
              Tab(text: 'Long Press Draggable'),
              Tab(text: 'InteractiveViewer'),
              Tab(text: 'Drag Target'),
              Tab(text: 'Dismissible'),
              Tab(text: 'SimpleAbsorbPointer'),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: TabBarView(
            children: [
              HeroMove(),
              LongPressDraggableExample(),
              InteractiveViewerExample(),
              DragTargetExample(),
              DismissibleSimpleMedium(),
              SimpleAbsorbPointer(),
            ],
          ),
        ),
      ),
    );
  }
}
