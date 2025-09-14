import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/utilities/customDeco.dart';
class TileCalculatorView extends StatefulWidget {
  const TileCalculatorView({super.key});

  @override
  State<TileCalculatorView> createState() => _TileCalculatorViewState();
}

class _TileCalculatorViewState extends State<TileCalculatorView> {
  final List<String> categoryItems = [
    'Floor Tiles',
    'Digital Wall Tiles',
    'High Depth Elevation',
    'Parking Tiles'
  ];
  String? categoryValue;
  final List<String> subcategoryItems = [
    'Double Charge 24"x24"',
    'Porcelain Tiles 24"x24"',
    'Nano Vitrified 24"x24"',
    'Gvt Vitrified 24"x24"',
    'Gvt Vitrified 24"x48"',
    'Marble Slab 32"x64"',
    'Double Charge 32"x32"',
    'Double Charge 24"x48"',
    'Gvt Vitrified 32"x48"',
    'Marbale Slab 32"x96"'
  ];
  String? subcategoryValue;
  final List<String> sizeItems = ['1', '2', '3', '4'];
  String? sizeValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tiles Calculator'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  decoration: CommonStyle.shadowBox(),
                  margin: const EdgeInsets.all(10),
                  child: InputDecorator(
                    decoration: CommonStyle.nameWithBorder('Calculate'),
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                    decoration:
                                        CommonStyle.textformDecorationNoIcon(
                                            'Length')),
                              ),
                              Expanded(
                                child: TextFormField(
                                    decoration:
                                        CommonStyle.textformDecorationNoIcon(
                                            'Width')),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          DropdownButtonHideUnderline(
                            child: SizedBox(
                              height: 60,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(90))),
                                child: DropdownButton(
                                    hint: const Text('select category'),
                                    // style: const TextStyle(color: Colors.amber),
                                    isExpanded: true,
                                    value: categoryValue,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    items: categoryItems
                                        .map((String categoryItems) {
                                      return DropdownMenuItem(
                                          value: categoryItems,
                                          child: Text(categoryItems));
                                    }).toList(),
                                    onChanged: ((String? newValue) {
                                      setState(() {
                                        categoryValue = newValue!;
                                        print(categoryValue);
                                      });
                                    })),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          DropdownButtonHideUnderline(
                            child: SizedBox(
                              height: 60,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(90))),
                                child: DropdownButton(
                                    hint: const Text('select sub-category'),
                                    // style: const TextStyle(color: Colors.amber),
                                    isExpanded: true,
                                    value: subcategoryValue,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    items: subcategoryItems
                                        .map((String subcategoryItems) {
                                      return DropdownMenuItem(
                                          value: subcategoryItems,
                                          child: Text(subcategoryItems));
                                    }).toList(),
                                    onChanged: ((String? newValue) {
                                      setState(() {
                                        subcategoryValue = newValue!;
                                        print(subcategoryValue);
                                      });
                                    })),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          DropdownButtonHideUnderline(
                            child: SizedBox(
                              height: 60,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(90))),
                                child: DropdownButton(
                                    hint: const Text('select size'),
                                    // style: const TextStyle(color: Colors.amber),
                                    isExpanded: true,
                                    value: sizeValue,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    items: sizeItems.map((String sizeItems) {
                                      return DropdownMenuItem<String>(
                                          value: sizeItems,
                                          child: Text(sizeItems));
                                    }).toList(),
                                    onChanged: ((String? newValue) {
                                      setState(() {
                                        sizeValue = newValue!;
                                        // print(sizeValue);
                                      });
                                    })

                                    // onChanged: (value) => ,
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton.icon(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                          elevation: 20),
                                      icon: const Icon(Icons.calculate_rounded),
                                      label: const Text('Calculate'))),
                              const SizedBox(width: 10),
                              Expanded(
                                  child: ElevatedButton.icon(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                          elevation: 20),
                                      icon: const Icon(Icons.restore_outlined),
                                      label: const Text('Reset'))),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
