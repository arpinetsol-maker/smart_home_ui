import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SwitchMember extends StatelessWidget {
  const SwitchMember({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),
      body: Column(
        children: [
          Container(
            height: 60,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromRGBO(178, 235, 242, 1),
              border: Border(
                bottom: BorderSide(color: Colors.black, width: 1),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Back button
                Positioned(
                  left: 10,
                  child: SizedBox(
                    width: 30,
                    height: 40,
                    child: FloatingActionButton(
                      heroTag: "switch_member_back",
                      elevation: 0,
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(31),
                        side: const BorderSide(color: Colors.black),
                      ),
                      onPressed: () {
                        Navigator.pop(context, '/connected');
                      },
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.black,
                        size: 18,
                      ),
                    ),
                  ),
                ),
                const Text(
                  'Switch members',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  left: 150,
                  child: Stack(
                    children: [
                      Material(
                        elevation: 10,
                        shadowColor: Colors.black,
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(3),
                            border: Border.all(color: Color(0xFF000000)),
                          ),
                          child: Text(''),
                        ),
                      ),
                      Positioned(
                        top: 20,
                        left: 36,
                        child: CircleAvatar(
                          radius: 40,
                          backgroundImage: AssetImage('assets/download.jpeg'),
                        ),
                      ),
                      Positioned(
                        top: 110,
                        left: 55,
                        child: Text('emily'),
                      ),
                    ],
                  ),
                ),
                //second
                Positioned(
                  top: 170,
                  left: 20,
                  right: 20,
                  child: Divider(
                    color: Colors.black,
                    thickness: 1,
                  ),
                ),

                Positioned(
                  top: 200,
                  left: 240,
                  child: SizedBox(
                    width: 400,
                    // height: 200,
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 1,
                                )),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          left: 46,
                          child: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage('assets/images.jpeg'),
                          ),
                        ),
                        Positioned(
                          top: 110,
                          left: 65,
                          child: Text('mary'),
                        ),
                      ],
                    ),
                  ),
                ),
                //SizedBox(height: 20,),
                // second container
                Positioned(
                  left: 40,
                  top: 200,
                  child: SizedBox(
                    width: 400,
                    // height: 200,
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 1,
                                )),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          left: 46,
                          child: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage('assets/download.jpeg'),
                          ),
                        ),
                        Positioned(
                          top: 110,
                          left: 65,
                          child: Text('lucy'),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 40,
                  top: 370,
                  child: SizedBox(
                    width: 400,
                    // height: 200,
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 1,
                                )),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          left: 46,
                          child: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage('assets/download.jpeg'),
                          ),
                        ),
                        Positioned(
                          top: 110,
                          left: 65,
                          child: Text('kendell'),
                        ),
                        Positioned(
                            top: 80,
                            right: 150,
                            child: FloatingActionButton(
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(context,
                                    '/login', ModalRoute.withName('/add'));
                              },
                              child: Icon(Icons.add),
                            )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
