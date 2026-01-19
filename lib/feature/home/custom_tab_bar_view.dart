import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/core/resources/font_manager.dart';
import 'package:todo/feature/home/custom_task_container.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

class CustomTabBarView extends StatefulWidget {
  final List<TaskEntity> todayTasks;
  final List<TaskEntity> overdueTasks;
  final List<TaskEntity> upcomingTasks;
  final List<TaskEntity> completedTasks;

  const CustomTabBarView({
    super.key,
    required this.todayTasks,
    required this.overdueTasks,
    required this.upcomingTasks,
    required this.completedTasks,
  });

  @override
  State<CustomTabBarView> createState() => _CustomTabBarViewState();
}

class _CustomTabBarViewState extends State<CustomTabBarView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Tab Bar
        TabBar(
          controller: _tabController,
          labelStyle: TextStyle(
            fontSize: FontSizeManager.s12,
            fontWeight: FontWeightManager.medium,
          ),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorAnimation: TabIndicatorAnimation.elastic,
          indicatorColor: ColorManager.primary,
          labelColor: ColorManager.primary,
          unselectedLabelColor: ColorManager.subTitleText,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorWeight: 1.0,
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.only(right: 24.w),
          dividerHeight: 0,
          tabs: [
            _buildTab('Today', widget.todayTasks.length),
            _buildTab('Upcoming', widget.upcomingTasks.length),
            _buildTab('Overdue', widget.overdueTasks.length),
            _buildTab('Done', widget.completedTasks.length),
          ],
        ),

        SizedBox(height: 16.h),

        // Tab Bar View
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // Today Tasks
              _buildTaskList(
                tasks: widget.todayTasks,
                emptyIcon: Icons.today_outlined,
                emptyTitle: 'No tasks for today',
                emptySubtitle: 'Add a task to get started',
              ),
              // Upcoming Tasks
              _buildTaskList(
                tasks: widget.upcomingTasks,
                emptyIcon: Icons.upcoming_outlined,
                emptyTitle: 'No upcoming tasks',
                emptySubtitle: 'Tasks scheduled for future dates will appear here',
              ),
              // Overdue Tasks
              _buildTaskList(
                tasks: widget.overdueTasks,
                emptyIcon: Icons.warning_amber_outlined,
                emptyTitle: 'No overdue tasks',
                emptySubtitle: 'Great job staying on track! 🎉',
                isOverdue: true,
              ),
              // Completed Tasks
              _buildTaskList(
                tasks: widget.completedTasks,
                emptyIcon: Icons.check_circle_outline,
                emptyTitle: 'No completed tasks yet',
                emptySubtitle: 'Complete a task to see it here',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTab(String title, int count) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title),
          if (count > 0) ...[
            SizedBox(width: 6.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: ColorManager.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeightManager.bold,
                  color: ColorManager.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTaskList({
    required List<TaskEntity> tasks,
    required IconData emptyIcon,
    required String emptyTitle,
    required String emptySubtitle,
    bool isOverdue = false,
  }) {
    if (tasks.isEmpty) {
      return _buildEmptyState(
        icon: emptyIcon,
        title: emptyTitle,
        subtitle: emptySubtitle,
        isOverdue: isOverdue,
      );
    }

    return ListView.builder(
      padding: EdgeInsets.only(top: 8.h),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return CustomTaskContainer(
          task: tasks[index],
          onTaskUpdated: () {
            // Tasks will automatically refresh via BlocConsumer
          },
        );
      },
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
    bool isOverdue = false,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64.sp,
            color: isOverdue
                ? Colors.green.withOpacity(0.5)
                : ColorManager.grayCool800.withOpacity(0.3),
          ),
          SizedBox(height: 16.h),
          Text(
            title,
            style: TextStyle(
              fontSize: FontSizeManager.s16,
              fontWeight: FontWeightManager.semiBold,
              color: ColorManager.textTitle,
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: FontSizeManager.s14,
                fontWeight: FontWeightManager.regular,
                color: ColorManager.subTitleText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}