import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:yes_no_app/features/shared/domain/entities/chart_data.dart';

class CustomBarChart extends StatelessWidget {
  /// Chart data.
  final List<ChartData> data;

  /// Min value.
  final double min;

  /// Max value.
  final double max;

  /// Value which a [ChartData] will start to be showed.
  final double interval;

  const CustomBarChart({
    super.key,
    required this.data,
    required this.min,
    required this.max,
    this.interval = 0,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final TooltipBehavior tooltip = TooltipBehavior(enable: true);

    return SfCartesianChart(
      primaryXAxis: CategoryAxis(),
      primaryYAxis: NumericAxis(minimum: min, maximum: max, interval: 10),
      tooltipBehavior: tooltip,
      series: <CartesianSeries<ChartData, String>>[
        ColumnSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData data, _) => data.x,
          yValueMapper: (ChartData data, _) => data.y,
          name: 'Gold',
          color: colorScheme.primaryContainer,
          borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
        ),
      ],
    );
  }
}
