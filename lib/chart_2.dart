import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
class Chart2 extends StatelessWidget {
   Chart2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      SizedBox(
        height: 200,
        width: 600,
       child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(2),
          border: Border.all(width: 1,color: Colors.black),
        ),
        child:Stack(
        children:[
          BarChart(
          BarChartData(
            barGroups: [
              makeGroupData(0, 20, 22, 18), // Jan
              makeGroupData(1, 25, 15, 10), // Feb
              makeGroupData(2, 12, 20, 27), // Mar
            ],
          maxY: 30,
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(y: 0,color: Colors.black,strokeWidth: 1)
            ],
          ),
          gridData: FlGridData(horizontalInterval: 8,show: true,drawVerticalLine: false),
          borderData:FlBorderData(show: false),
          titlesData: FlTitlesData(
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles:false),
            ),
            topTitles: AxisTitles(
              sideTitles:SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false,
              interval:  10,
                getTitlesWidget: (value,meta){
                return Padding(padding: EdgeInsets.only(top:12),
                child: Text('${value.toInt()}',style: TextStyle(fontSize: 10),
                ),
                );
                }
              ),
            ),
              bottomTitles: AxisTitles(
              sideTitles: SideTitles(
             showTitles: true,
             getTitlesWidget: (value, meta) {
               const days = ['Jan', 'Feb', 'March'];
             return Padding(
           padding: const EdgeInsets.only(top: 5),
           child: Text(days[value.toInt()]),
          );
          },
             ),
    ),
          ),
        ),
        ),
          Text('This Months`s Statistic',style: TextStyle(fontWeight: FontWeight.bold),),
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
            child: Text('3600 kWh',style: TextStyle(color: Colors.white),
            ),
          ),
          ),
          Positioned(
            top: 200,
            child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(1),
                  color: Color(0xFFFFD58A),
                ),
                child: Text('.'),
              )
            ],
          ),
          ),
          ],
        ),
      ) ,
      ),
    );
  }
}
const Color bedroomColor  = Color(0xFFFFD58A); // Yellow
const Color livingColor   = Color(0xFFBFE7E4); // Teal
const Color bathroomColor = Color(0xFFDCC8FF); // Purple

BarChartGroupData makeGroupData(
    int x,
    double bedroom,
    double living,
    double bathroom,
    ) {
  return BarChartGroupData(
    x:x,
    barsSpace: 13, // space between bars in group
    barRods: [
      BarChartRodData(
        toY: bedroom,
        width: 12,
        color: bedroomColor,
        borderRadius: BorderRadius.circular(6),
      ),
      BarChartRodData(
        toY: living,
        width: 12,
        color: livingColor,
        borderRadius: BorderRadius.circular(6),
      ),
      BarChartRodData(
        toY: bathroom,
        width: 12,
        color: bathroomColor,
        borderRadius: BorderRadius.circular(6),
      ),
    ],
  );
}
