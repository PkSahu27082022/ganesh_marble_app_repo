import 'package:flutter/material.dart';

class ManufacPage extends StatefulWidget {
  const ManufacPage({super.key});

  @override
  State<ManufacPage> createState() => _ManufacPageState();
}

class _ManufacPageState extends State<ManufacPage> {
  var pageTitle = 'More';
  String dropValue1 = 'All';
  String dropValue2 = ' ';
  var items1 = [
    'All',
    'Floor Tiles',
    'Digital Wall Tiles',
    'High Depth Elevation',
    'Parking Tiles',
    ' Posters',
    ' Sanitary Ware',
    'Chemicals',
    'Rangoli & Border',
    'Step and Riser',
    'Kitchen Sink',
    'Faucets',
    'Rooting Tiles',
    'Cement Paver Block',
    'Laminated & Plywood'
  ];
  var items2 = [' ', 'All'];
  bool listChange = false;

  @override
  Widget build(BuildContext context) {
    var pageTitle = 'Manufacturer';
    return Scaffold(
      //backgroundColor: Color.fromARGB(255, 192, 226, 207),
      // drawer: loginDrawer(),
      // bottomNavigationBar: bottomAppBar(),
      body: Container(
        padding: const EdgeInsets.all(30),
        child: Column(children: [
          Row(
            children: [
              Expanded(
                  flex: 1,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton(
                      menuMaxHeight: 500,
                      isExpanded: true,
                      // focusColor: Colors.amberAccent,
                      value: dropValue1,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      items: items1.map((String items1) {
                        return DropdownMenuItem(
                            value: items1, child: Text(items1));
                      }).toList(),
                      onChanged: ((String? newValue) {
                        setState(() {
                          dropValue1 = newValue!;
                          listChange = true;
                        });
                        Future.delayed(const Duration(seconds: 1), (() {
                          setState(() {
                            _loading();
                            listChange = false;
                          });
                        }));
                      }),
                    ),
                  )),
              Expanded(
                  flex: 2,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton(
                      value: dropValue2,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      items: items2.map((String items2) {
                        return DropdownMenuItem(
                            value: items2, child: Text(items2));
                      }).toList(),
                      onChanged: ((String? newValue) {
                        setState(() {
                          dropValue2 = newValue!;
                          listChange = true;
                        });
                        Future.delayed(const Duration(seconds: 1), (() {
                          setState(() {
                            _loading();
                            listChange = false;
                          });
                        }));
                      }),
                    ),
                  )),
              const SizedBox(
                height: 55,
              ),
            ],
          ),
          const SizedBox(
            height: 25,
          ),
          listChange
              ? _loading()
              : const Text(
                  'No Manufacturer found in Lucknow',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                )
        ]),
      ),
    );
  }

  Widget _loading() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const <Widget>[
        SizedBox(
          height: 20,
        ),
        CircularProgressIndicator(),
        Text('\t\tPlease wait ...')
      ],
    );
  }
}
