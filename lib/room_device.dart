import 'package:flutter/material.dart';
import 'package:smart_home/room_tab.dart';
import 'xp_bar.dart';
import 'overview.dart';

class RoomDevice extends StatelessWidget {
  const RoomDevice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// TOP BAR
            Stack(
              children: [
                Container(
                  width: 500,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(178, 235, 242, 1),
                    border: Border(
                      bottom: BorderSide(color: Colors.black, width: 1),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: FloatingActionButton(
                    elevation: 20,
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(31),
                      side: const BorderSide(color: Colors.black),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded),
                    onPressed: () {
                      Navigator.pushNamed(context, '/tab_home');
                    },
                  ),
                ),
              ],
            ),

            Column(
              children: [
                const SizedBox(height: 10),

                /// MONTHLY EXPENSE CARD
                Container(
                  width: 400,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(width: 1, color: Colors.black),
                  ),
                  child: Stack(
                    children: [
                      const Positioned(
                        left: 80,
                        bottom: 55,
                        child: Text(
                          'Monthly Expenses',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Positioned(
                        bottom: 60,
                        left: 300,
                        child: Container(
                          width: 80,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.yellow,
                            borderRadius: BorderRadius.circular(2),
                            border: Border.all(width: 1, color: Colors.black),
                          ),
                          child:InkWell(
                            onTap: (){
                              Navigator.pushNamed(context,'/overview');
                            },
                          child: const Align(
                            child: Text('see all'),
                          ),
                        ),),
                      ),
                      const Positioned(
                        bottom: 20,
                        left: 40,
                        child: XpBar(
                          currentXp: 40,
                          maxXp: 100,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                const RoomTabs(),
                const SizedBox(height: 30),

                /// DEVICE STACK
                SizedBox(
                  height: 500,
                  width: 400,
                  child: Stack(
                    children: [

                      /// FIRST CARD
                      Positioned(
                        left: 1,
                        child: Material(
                          elevation: 19,
                          child: Container(
                            width: 180,
                            height: 180,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 1,
                        child: SizedBox(
                          width: 180,
                          height: 80,
                          child: Card(
                            color: const Color.fromRGBO(178, 235, 242, 1),
                            child: const Icon(Icons.lightbulb,size: 35,),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 100,
                        left: 40,
                        child: Text(
                          'Main Light',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                      ),
                      Positioned(
                        top: 140,
                        left: 40,
                        child: Container(
                          alignment: Alignment.center,
                          width: 50,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(83, 216, 55, 1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text('ON'),
                        ),
                      ),
                      const Positioned(
                        top: 140,
                        left: 100,
                        child: Text('56%'),
                      ),

                      /// SECOND CARD
                      Positioned(
                        left: 200,
                        child: Material(
                          elevation: 19,
                          child: Container(
                            width: 180,
                            height: 180,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 200,
                        child: SizedBox(
                          width: 180,
                          height: 80,
                          child: Card(
                            color: const Color.fromRGBO(170, 148, 207, 1),
                            child: const Icon(Icons.thermostat,size: 35,),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 100,
                        left: 230,
                        child: Text(
                          'Heating',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                      ),
                      Positioned(
                        top: 140,
                        left: 230,
                        child: Container(
                          alignment: Alignment.center,
                          width: 50,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(250, 48, 32, 1.0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text('OFF',style: TextStyle(color: Colors.white),),
                        ),
                      ),
                      const Positioned(
                        top: 140,
                        left: 290,
                        child: Text('26%'),
                      ),

                      /// VACUUM
                      Positioned(
                        top: 210,
                        left: 2,
                        child: Container(
                          width: 175,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            border: Border.all(color: Colors.black),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                height: 45,
                                width: 50,
                                child: Card(
                                  color: const Color.fromRGBO(255, 112, 112, 1.0),
                                  child: const Icon(Icons.brush),
                                ),
                              ),
                              const Text('Vacuum cleaner'),
                            ],
                          ),
                        ),
                      ),

                      /// SECOND SMALL CARD
                      Positioned(
                        top: 210,
                        left: 200,
                        child: Container(
                          width: 175,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            border: Border.all(color: Colors.black),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                height: 45,
                                width: 50,
                                child: Card(
                                  color: const Color.fromRGBO(255, 251, 135, 1.0),
                                  child: const Icon(Icons.wifi),
                                ),
                              ),
                              const Text('WI-FI'),
                            ],
                          ),
                        ),
                      ),
                      ///third card
                      Positioned(
                        top: 270,
                        left: 3,
                        child: Container(
                        width: 100,
                        height: 120,
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(12),
                         color: Colors.white,
                         border: Border.all(
                           color: Colors.black,
                         ),
                       ),
                       // color: Colors.white,
                        child: Column(
                          children: [
                            SizedBox(
                              width:95,
                           height: 60,
                           child: Card(
                              color: const Color.fromRGBO(250, 139, 59, 1.0),
                              child: Icon(Icons.air,size: 40,),
                            ),),
                            SizedBox(height: 10,),
                            Text('A/C',style: TextStyle(fontSize: 20),),
                          ],
                        ),
                      ),
                      ),
                      Positioned(
                        top: 320,
                        left: 170,
                        child: FloatingActionButton(
                          heroTag: 'btn',
                            backgroundColor: Color.fromRGBO(255, 221, 108, 1.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: const BorderSide(color: Colors.black),
                            ),
                            onPressed: (){
                      },
                          child: Icon(Icons.add),
                      ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
