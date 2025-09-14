import 'package:flutter/material.dart';

class SelectLocation extends StatelessWidget {
  const SelectLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select a location'),
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.keyboard_arrow_down_sharp)),
      ),
      body: GridView.builder(
        physics: const BouncingScrollPhysics(
            decelerationRate: ScrollDecelerationRate.fast),
        itemCount: 6,
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 1),
        itemBuilder: (context, index) {
          // return _showVehicle();
        },
        // child: ,
      ),
    );
  }

  // Widget _showVehicle() {
  //   return Card(
  //     child: Column(
  //       children: [Image.asset('assets/vehicle_assets/cargo.jpg')],
  //     ),
  //   );
  // }
}
