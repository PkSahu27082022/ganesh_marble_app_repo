import 'package:flutter/material.dart';

class TransportView extends StatelessWidget {
  const TransportView({super.key});

  @override
  Widget build(BuildContext context) {
    // return const Placeholder();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Transport'),
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back, color: Colors.black)),
      ),
      body: GridView.builder(
        physics: const BouncingScrollPhysics(
            decelerationRate: ScrollDecelerationRate.fast),
        itemCount: 7,
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 1),
        itemBuilder: (context, index) {
          return _showVehicle(context, 'cargo', 'Truck', '(300 Kg)');
        },
      ),
    );
  }

  Widget _showVehicle(BuildContext context, String assetName,
      String vehicleName, String vehicleCap) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FinalDeatils(),
            ));
      },
      child: Card(
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/$assetName.jpg', fit: BoxFit.fill),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: Border.all(
                          color: Colors.black,
                          width: 0.9,
                          strokeAlign: 0,
                          style: BorderStyle.solid)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Vehicle : $vehicleName',
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Vehicle capacity $vehicleCap',
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _getTransDetails() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          // return _finalDetails();
        },
      ),
    );
  }

  // Widget _finalDetails() {
  //   return Card(
  //     elevation: 5,
  //     color: const Color.fromARGB(255, 223, 222, 222),
  //     child: Container(
  //       child: Row(
  //         children: [
  //           Expanded(flex: 1, child: Image.asset('assets/dlll.jpg')),
  //           Expanded(
  //               flex: 2,
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.start,
  //                 children: [
  //                   const Text('Name :'),
  //                   const Text('Vehicle Type :'),
  //                   const Text('Vehicle No :'),
  //                   const Text('Mobile No :'),
  //                   Row(
  //                     children: <Widget>[
  //                       const Icon(Icons.whatshot_sharp),
  //                       const Icon(Icons.ac_unit_outlined),
  //                       const Icon(Icons.access_time_outlined)
  //                     ],
  //                   )
  //                 ],
  //               ))
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

class FinalDeatils extends StatelessWidget {
  const FinalDeatils({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return _finalDetails(context, 'Driver Name', 'Truck/Cargo/etc',
              'UP32BC0001', '1234567890');
        },
      ),
    );
  }

  Widget _finalDetails(BuildContext context, String pName, String vType,
      String vNo, String mobNo) {
    return Card(
      elevation: 5,
      color: const Color.fromARGB(255, 245, 242, 242),
      child: Container(
        padding: const EdgeInsets.all(5),
        // margin: const EdgeInsets.only(left: 20),
        child: Row(
          children: [
            Expanded(flex: 1, child: Image.asset('assets/dlll.jpg')),
            const SizedBox(width: 10),
            Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Name : $pName',
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, letterSpacing: 0.5),
                    ),
                    Text('Vehicle Type : $vType',
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, letterSpacing: 0.5)),
                    Text('Vehicle No : $vNo',
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, letterSpacing: 0.5)),
                    Text('Mobile No : $mobNo',
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, letterSpacing: 0.5)),
                    Row(
                      children: const <Widget>[
                        Icon(Icons.whatshot_sharp, size: 50),
                        Icon(Icons.ac_unit_outlined, size: 50),
                        Icon(Icons.access_time_outlined, size: 50)
                      ],
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
