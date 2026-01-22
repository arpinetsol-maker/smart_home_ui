import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_home/chart_1.dart';
import 'chart_1.dart';
import 'chart_2.dart';

class Overview extends StatelessWidget {
  const Overview({super.key});

  @override

  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(178, 235, 242, 1),
                    border: Border(
                      bottom: BorderSide(color: Colors.black, width: 1),
                    ),
                  ),
                ),
                Positioned(
                  left: 175,
                  top: 15,
                  child: Text('Overview',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),),
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 8),
                  child: SizedBox(
                    width: 30,
                    height: 40,
                    child: FloatingActionButton(
                      heroTag: "overview_back",
                      elevation: 20,
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(31),
                        side: const BorderSide(color: Colors.black),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.black,
                        size: 20,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/room_device');
                      },
                    ),
                  ),
                ),

              ],
          ),
             SizedBox(height: 30,),
             SizedBox(
               height: 200,
         width: 400,
             child:  Chart1(),),
            ///second graph
            SizedBox(height: 40,),
            SizedBox(
              height: 200,
              width: 400,
              child:  Chart2(),),

            SizedBox(height: 40,),
           Container(
             width: 400,
             height: 100,
             decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(6),
               border: Border.all(
                 color: Colors.black,
                 width: 1,
               ),
             ),
             child: Row(
               children: [
                 //left side 
                 Column(
                   children: [
                     Row(
                       children: [
                         Padding(padding: EdgeInsets.only(left: 20,top: 10),
                        child: Icon(Icons.calendar_month),),
                         Padding(padding: EdgeInsets.only(left: 15,top: 8),
                        child: Text('Today'),),
                       ],
                     ),
                     Padding(
                       padding: EdgeInsets.only(left: 45),
                       child: Text('58',style: TextStyle(fontSize: 20),),),
                     Padding(
                       padding: EdgeInsets.only(left: 45),
                    child: Text('kWh'),),
                   ],
                 ),
                 SizedBox(
                   width: 100,
                child: VerticalDivider(
                   color: Color.fromRGBO(0, 0, 0, 1.0),
                   thickness: 2,
                 ),),
      //right side
      Column(
       // mainAxisAlignment: MainAxisAlignment.start,
       // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(right:5,top: 10,),
                child: Icon(Icons.calendar_month),),
              Padding(padding: EdgeInsets.only(right:10,top: 8),
                child: Text('This month'),),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Text('586.021',style: TextStyle(fontSize: 20),),),
          Padding(
            padding: EdgeInsets.only(left: 1),
            child: Text('kWh'),),
        ],
      ),
        ],
             ),
           ),
      ],
    ),
      ),
    );
  }
}
