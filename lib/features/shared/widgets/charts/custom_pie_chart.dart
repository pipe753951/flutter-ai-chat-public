import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:yes_no_app/features/shared/domain/entities/chart_data.dart';

class CustomPieChart extends StatelessWidget {
  /// Chart data.
  final List<ChartData> data;

  const CustomPieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          flex: 2,
          child: SfCircularChart(
            series: <CircularSeries>[
              // Render pie chart
              PieSeries<ChartData, String>(
                dataSource: data,
                pointColorMapper: (ChartData data, _) => data.color,
                xValueMapper: (ChartData data, _) => data.x,
                yValueMapper: (ChartData data, _) => data.y,
                explode: true,
              ),
            ],
          ),
        ),
        Flexible(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: data.map((item) => PieChart(item)).toList(),
          ),
        ),
      ],
    );
  }
}

class PieChart extends StatelessWidget {
  final ChartData chartData;

  const PieChart(this.chartData, {super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: 4,
      children: [
        Container(
          width: 15,
          height: 15,
          decoration: BoxDecoration(
            color: chartData.color ?? colorScheme.primary,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        Text(chartData.x),
      ],
    );
  }
}
