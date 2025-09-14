import 'package:flutter/material.dart';

class NearStoreView extends StatelessWidget {
  const NearStoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Near Store')),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return _fullBox();
        },
      ),
    );
  }

  Widget _fullBox() {
    return Card(
      child: Column(
        children: [
          Image.asset('assets/dlll.jpg'),
          const SizedBox(height: 10),
          const Text('Dealer\'s complete details',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }
}
