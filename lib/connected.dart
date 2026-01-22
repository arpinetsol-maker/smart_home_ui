import 'package:flutter/material.dart';
import 'package:smart_home/switch_member.dart';

class Connected extends StatefulWidget {
  const Connected({super.key});

  @override
  State<Connected> createState() => _ConnectedState();
}

class _ConnectedState extends State<Connected>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFFF),

      body: TabBarView(
        controller: _tabController,
        children: [
          Stack(
            children: [
              Positioned(
                top: 70,
                left: 125,
                child: const Icon(Icons.phone_android, size: 200),
              ),
              Positioned(
                top: 50,
                left: 220,
                child: Card(
                  elevation: 20,
                  color: Color.fromRGBO(178, 235, 242, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                    side: const BorderSide(color: Colors.black, width: 2),
                  ),
                  child: const Icon(Icons.link_sharp, size: 100),
                ),
              ),
              Positioned(
                top: 200,
                left: 97,
                child: Card(
                  elevation: 20,
                  color: Colors.deepPurple[200],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: Colors.black, width: 2),
                  ),
                  child: const Icon(Icons.connected_tv_sharp, size: 90),
                ),
              ),
              Positioned(
                top: 350,
                left: 130,
                child: const Text(
                  'Your device is\nnow connected!!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Positioned(
                top: 500,
                left: 120,
                child: SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow[100],
                      elevation: 20,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: Colors.black),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/tab_home');
                    },
                    child: const Text('Go To Home'),
                  ),
                ),
              ),
            ],
          ),
          SwitchMember(),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        elevation: 20,
        heroTag: 'go back',
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.black),
        ),
        onPressed: () {
          Navigator.pushNamed(context, '/add');
        },
        child: const Icon(Icons.add, color: Colors.black),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Material(
        elevation: 10,
        color: Color.fromRGBO(178, 235, 242, 1),
        child: SizedBox(
          height: 70,
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.black,
            tabs: const [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.people_alt_rounded), text: 'Members'),
            ],
          ),
        ),
      ),
    );
  }
}
