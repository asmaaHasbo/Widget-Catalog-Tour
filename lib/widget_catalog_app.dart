import 'package:flutter/material.dart';
import 'package:widgets_catalog/draggable_sheet_examples.dart';
import 'package:widgets_catalog/widgets_catalog/carousel_view_examples.dart';
import 'package:widgets_catalog/widgets_catalog/interaction_widgets_section/iteraction_widgets.dart';
import 'package:widgets_catalog/widgets_catalog/nested_scroll_view.dart';
import 'package:widgets_catalog/widgets_catalog/notification_listener_example.dart';
import 'package:widgets_catalog/widgets_catalog/recorded_list_view.dart';
import 'package:widgets_catalog/widgets_catalog/refresh_indicator.dart';

class WidgetCatalogApp extends StatefulWidget {
  const WidgetCatalogApp({super.key});

  @override
  State<WidgetCatalogApp> createState() => _WidgetCatalogAppState();
}

class _WidgetCatalogAppState extends State<WidgetCatalogApp> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      //عدد ال taps
      length: 7,
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Widgets Catalog')),
          bottom: TabBar(
            padding: EdgeInsetsDirectional.zero,
            isScrollable: true,
            //------ اسامي ال  taps
            tabs: [
              Tab(text: 'InteractionWidgets'),
              Tab(text: 'Reorderable List'),
              Tab(text: 'Refresh Indicator'),
              Tab(text: 'NotificationListenerExample'),
              Tab(text: 'NestedScroll View'),
              Tab(text: 'Draggable Sheet'),
              Tab(text: 'CarouselView Examples'),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: TabBarView(
            children: [
              InteractionWidgets(),
              SimpleReorderableListView(),
              SimpleRefreshIndicator(),
              SimpleNotificationListener(),
              NestedScrollViewExample(),
              DraggableSheetExamples(),
              CarouselViewExamples(),
            ],
          ),
        ),
      ),
    );
  }
}
