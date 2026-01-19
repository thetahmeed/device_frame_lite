import 'package:flutter/material.dart';
import 'package:device_frame_lite/frame/device_frame.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DeviceFrame(
      orientation: Orientation.portrait,
      screen: Scaffold(
        body: Column(children: [Text('Hello, Device Frame!')]),
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('Device Frame AppBar'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Container(
            height: 50,
            color: Colors.blue,
            child: Center(
              child: Text(
                'Bottom Navigation Bar',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
