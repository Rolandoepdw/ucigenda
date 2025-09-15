import 'package:flutter/material.dart';
import 'package:ucigenda/core/ui/style/app_colors.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';

class UCIgendaDrawer extends StatelessWidget {
  const UCIgendaDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingS),
      child: Drawer(
        shape: ShapeBorder.lerp(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          0.5,
        ),
        child: ListView(
          // Important: Remove any padding from the ListView.
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: AppColors.uciBlue),
              child: Image.asset('assets/uci_logo 2.jpg'),
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingM,
              ),
              title: const Row(
                children: [
                  Icon(Icons.home_outlined),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Dashboard'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '/');
              },
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingM,
              ),
              title: const Row(
                children: [
                  Icon(Icons.calendar_month_outlined),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Calendar'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '');
              },
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingM,
              ),
              title: const Row(
                children: [
                  Icon(Icons.dashboard_outlined),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Task Templates'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '/task-templates');
              },
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingM,
              ),
              title: const Row(
                children: [
                  Icon(Icons.work_outline),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Work Plans'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '');
              },
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingM,
              ),
              title: const Row(
                children: [
                  Icon(Icons.task_outlined),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Tasks'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '');
              },
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingXS,
              ),
              title: const Row(
                children: [
                  Icon(Icons.notes_outlined),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Notes'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '');
              },
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingS,
                vertical: AppDimensions.paddingXS,
              ),
              title: const Row(
                children: [
                  Icon(Icons.settings_outlined),
                  SizedBox(width: AppDimensions.paddingS),
                  Text('Settings'),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '');
              },
            ),
          ],
        ),
      ),
    );
  }
}
