import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';

class DeviceChartCard extends StatelessWidget {
  final List<FlSpot> spots; // Los puntos de la gráfica
  final double maxY; // Para ajustar la escala vertical

  const DeviceChartCard({
    super.key,
    required this.spots,
    this.maxY = 2.5,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Nivel del Agua (7 dias)",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 30), // Espacio para que la gráfica respire
          
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 0.55, // Líneas horizontales como en tu imagen
                  getDrawingHorizontalLine: (value) {
                    return const FlLine(color: Colors.white10, strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  // Ocultamos títulos derechos y superiores
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  
                  // Títulos Izquierdos (Metros)
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      interval: 0.55,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toStringAsFixed(2)}m', // Ej: 1.65m
                          style: const TextStyle(color: Colors.white54, fontSize: 10),
                        );
                      },
                    ),
                  ),
                  
                  // Títulos Inferiores (Días)
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        const days = ['Lun', 'Mar', 'Mier', 'Jue', 'Vier', 'Sab', 'Dom'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(days[value.toInt()], style: const TextStyle(color: Colors.white70, fontSize: 12)),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: maxY,
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true, // Curva suave
                    color: AppTheme.primaryBlue, // Azul RiverSafe
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(show: false), // Sin relleno abajo
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}