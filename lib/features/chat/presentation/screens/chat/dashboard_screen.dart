import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:yes_no_app/features/chat/presentation/widgets/home/side_menu.dart';
import 'package:yes_no_app/features/shared/domain/shared_domain.dart';
import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

class DashboardScreen extends StatelessWidget {
  static const String routeName = 'dashboard';

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    // Scaffold key, used for close drawer
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: colorScheme.surface,
          systemNavigationBarColor: colorScheme.surface,
        ),
      ),
      drawer: SideMenu(scaffoldKey: scaffoldKey),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          DisplaySmallText(text: 'Dashboard'),
          HeadlineMediumText(text: 'Horas'),
          _DashboardCard(
            title: 'Menú',
            icon: Icons.chat_bubble_rounded,
            child: CustomBarChart(
              min: 0,
              max: 20,
              interval: 0,
              data: [
                ChartData('L', 10),
                ChartData('M', 10),
                ChartData('m', 10),
                ChartData('J', 10),
                ChartData('V', 10),
                ChartData('S', 10),
                ChartData('D', 10),
              ],
            ),
          ),
          _DashboardCard(
            title: 'Tipos de palabras',
            icon: Icons.chat_bubble_rounded,
            child: CustomPieChart(
              data: [
                ChartData('Verbs', 256),
                ChartData('Adverbs', 140),
                ChartData('Nouns', 30),
                ChartData('Adjectives', 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _DashboardCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card.filled(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          spacing: 5,
          children: [
            // Header
            _DashboardCardHeader(icon: icon, title: title),

            // Content
            SizedBox(
              width: double.infinity,
              height: 200,
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCardHeader extends StatelessWidget {
  const _DashboardCardHeader({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final Color foregroundColor = colorScheme.onSecondaryContainer;

    return Row(
      spacing: 10,
      children: [
        Icon(icon, color: foregroundColor),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: foregroundColor,
          ),
        ),
      ],
    );
  }
}
