import 'package:flutter/material.dart';



class NestedScrollViewExample extends StatelessWidget {
  const NestedScrollViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        // متحكم للتحكم في موضع التمرير للعرض الخارجي
        controller: ScrollController(),
        
        // اتجاه التمرير - عمودي أو أفقي
        scrollDirection: Axis.vertical,
        
        // هل التمرير في الاتجاه المعاكس لاتجاه القراءة
        reverse: false,
        
        // فيزياء التمرير - كيف يستجيب للمدخلات
        physics: ClampingScrollPhysics(),
        
        // سلوك بداية السحب
        // dragStartBehavior: DragStartBehavior.start,
        
        // هل يجب إعطاء أولوية لطفو header slivers قبل التمرير في الجسم
        floatHeaderSlivers: true,
        
        // سلوك القطع للمحتوى
        clipBehavior: Clip.hardEdge,
        
        // سلوك اختبار اللمس
        hitTestBehavior: HitTestBehavior.opaque,
        
        // معرف الاستعادة لحفظ موضع التمرير
        restorationId: 'nested_scroll_view',
        
        // سلوك التمرير المخصص
        scrollBehavior: ScrollConfiguration.of(context).copyWith(
          scrollbars: false,
        ),
        
        // باني الـ slivers للرأس (الجزء العلوي)
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            // SliverAppBar مع تكوينات متقدمة
            SliverAppBar(
              // عنوان الـ AppBar
              title: Text(
                'NestedScrollView Demo',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              
              // الارتفاع المتوسع للـ AppBar
              expandedHeight: 200.0,
              
              // هل يطفو الـ AppBar عندما يتم التمرير للخلف
              floating: true,
              
              // هل يبقى مثبتاً في الأعلى
              pinned: true,
              
              // هل ينطبق بعد الطفو
              snap: false,
              
              // لون الخلفية
              backgroundColor: Colors.deepPurple,
              
              // لون المقدمة (النصوص والأيقونات)
              foregroundColor: Colors.white,
              
              // ارتفاع الظل
              elevation: 4,
              
              // المحتوى المرن الذي يتوسع ويتقلص
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  'Flexible Header',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.deepPurple,
                        Colors.purple,
                        Colors.deepPurple[300]!,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.landscape,
                      size: 80,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ),
                centerTitle: true,
                collapseMode: CollapseMode.parallax,
              ),
              
              // الأيقونات في النهاية
              actions: [
                IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.more_vert),
                  onPressed: () {},
                ),
              ],
              
              // الـ TabBar في الأسفل
              bottom: TabBar(
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                tabs: [
                  Tab(
                    icon: Icon(Icons.home),
                    text: 'Home',
                  ),
                  Tab(
                    icon: Icon(Icons.business),
                    text: 'Business',
                  ),
                  Tab(
                    icon: Icon(Icons.school),
                    text: 'Education',
                  ),
                ],
              ),
            ),
            
            // SliverOverlapAbsorber لضمان المحاذاة الصحيحة
            SliverOverlapAbsorber(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
              sliver: SliverToBoxAdapter(
                child: Container(
                  height: 50,
                  color: Colors.grey[100],
                  child: Center(
                    child: Text(
                      'Fixed Header Section',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        
        // جسم الـ NestedScrollView - عادة TabBarView
        body: TabBarView(
          children: [
            // التبويب الأول - Home
            _buildTabContent(
              title: 'Home Content',
              color: Colors.blue,
              icon: Icons.home,
              itemCount: 50,
            ),
            
            // التبويب الثاني - Business
            _buildTabContent(
              title: 'Business Content',
              color: Colors.green,
              icon: Icons.business,
              itemCount: 30,
            ),
            
            // التبويب الثالث - Education
            _buildTabContent(
              title: 'Education Content',
              color: Colors.orange,
              icon: Icons.school,
              itemCount: 40,
            ),
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لبناء محتوى كل تبويب
  Widget _buildTabContent({
    required String title,
    required Color color,
    required IconData icon,
    required int itemCount,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return CustomScrollView(
          // المفتاح الأساسي للتمرير - مهم لـ NestedScrollView
          key: PageStorageKey<String>(title),
          slivers: <Widget>[
            // SliverOverlapInjector لمعالجة التداخل مع الـ header
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            
            // محتوى إضافي ثابت في بداية كل تبويب
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: color.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      icon,
                      size: 40,
                      color: color,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'This is the $title section with $itemCount items',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // قائمة العناصر القابلة للتمرير
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (BuildContext context, int index) {
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(16),
                      leading: CircleAvatar(
                        backgroundColor: color,
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        '$title Item ${index + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text(
                            'Description for item ${index + 1}',
                            style: TextStyle(
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 16,
                                color: Colors.amber,
                              ),
                              SizedBox(width: 4),
                              Text(
                                '4.${(index % 5) + 3}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Spacer(),
                              Text(
                                '\$${(index + 1) * 5}.99',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.favorite_border,
                          color: color,
                        ),
                        onPressed: () {},
                      ),
                      onTap: () {
                        print('Tapped on $title Item ${index + 1}');
                      },
                    ),
                  );
                },
                childCount: itemCount,
              ),
            ),
            
            // مساحة إضافية في النهاية
            SliverToBoxAdapter(
              child: Container(
                height: 80,
                margin: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'End of $title',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}