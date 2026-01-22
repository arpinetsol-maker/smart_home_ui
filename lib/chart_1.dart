import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_home/xp_bar.dart';
class Chart1 extends StatelessWidget {
  Chart1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      /// BAR CHART
      body: SizedBox(
        height: 200,
        width: 600,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(width: 1, color: Colors.black),
          ),
          child:Stack(
          children: [
            BarChart(
            BarChartData(
              maxY: 50,
              extraLinesData: ExtraLinesData(
                horizontalLines: [
                  HorizontalLine(
                    y: 0,
                    color: Colors.black,
                    strokeWidth: 1,
                  ),
                ],
              ),

              gridData: FlGridData(show: true, horizontalInterval:8,
                drawVerticalLine: false,),
              borderData: FlBorderData(show: false),

              titlesData: FlTitlesData(
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),

                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 10,
                    //reservedSize: 20,
                    getTitlesWidget: (value, meta) {
                      return Padding(
                        padding:const EdgeInsets.only(top: 12),
                      child:Text("${value.toInt()}", style: TextStyle(fontSize: 10,),),
                      );
                    }
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                      return Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(days[value.toInt()]),
                      );
                    },
                  ),
                ),
              ),

              barGroups: [
                bar(0, 34),
                bar(1, 25),
                bar(2, 28),
                bar(3, 32),
                bar(4, 22),
                bar(5, 40),
                bar(6, 35),
              ],
            ),
          ),
            Positioned(
              left: 15,
              child: Text('This Months`s Statistic',
              style: TextStyle(fontWeight: FontWeight.bold),),),
            Positioned(
              top: 2,
              right: 100,

              child:  Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.black,
                ),
                //alignment: Alignment.center,
                // color: Colors.black,
                child: Text('400 kWh',style: TextStyle(color: Colors.white),
                ),
              ),
            ),
        ],
        ),
        ),
      ),
    );
  }



  BarChartGroupData bar(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 14,
          borderRadius: BorderRadius.circular(8),
          color: Colors.pinkAccent[100],
        ),
      ],
    );
  }
}
