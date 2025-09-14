import 'package:flutter/material.dart';

class WorkersView extends StatelessWidget {
  const WorkersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workers')),
      body: GridView.builder(
        physics: const BouncingScrollPhysics(
            decelerationRate: ScrollDecelerationRate.fast),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 2, mainAxisSpacing: 1),
        itemBuilder: (context, index) {
          return _showWorkers(context, 'construction', 'Mistri');
        },
      ),
    );
  }

  Widget _showWorkers(
      BuildContext context, String assetName, String titleName) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PersonDetails(),
            ));
      },
      child: Card(
        elevation: 5,
        child: Column(
          children: [
            Image.asset('assets/$assetName.jpg', fit: BoxFit.fill),
            const SizedBox(height: 30),
            Expanded(
                child: Container(
                    padding: const EdgeInsets.all(5),
                    // height: 20,
                    // margin: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 25),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        // shape: BoxShape.rectangle,
                        border: Border.all(
                            color: Colors.black,
                            width: 0.9,
                            strokeAlign: 0,
                            style: BorderStyle.solid)),
                    child: Text(
                      'Title : Tiles $titleName',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w600),
                    )))
          ],
        ),
      ),
    );
  }
}

class PersonDetails extends StatelessWidget {
  const PersonDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return _finalDetails(
              context, 'Name', '1234567890', 'Lucknow Lucknow');
        },
      ),
    );
  }

  Widget _finalDetails(
      BuildContext context, String pName, String wMob, String wAddress) {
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
                    Text('Vehicle Type : $wMob',
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, letterSpacing: 0.5)),
                    Text('Vehicle No : $wAddress',
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, letterSpacing: 0.5)),
                    // Text('Mobile No : $mobNo',
                    //     style: const TextStyle(
                    //         fontWeight: FontWeight.w500, letterSpacing: 0.5)),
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
