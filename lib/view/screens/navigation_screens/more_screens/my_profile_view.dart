import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/utilities/customDeco.dart';



class MyProfileView extends StatefulWidget {
  const MyProfileView({super.key});

  @override
  State<MyProfileView> createState() => _MyProfileViewState();
}

class _MyProfileViewState extends State<MyProfileView> {
  var stateItems = [
    'West Bengal',
    'Uttrakhand',
    'Uttar Pradesh',
    'Tripura',
    'Telangana',
    'Tamil Nadu',
    'Sikkim',
    'Rajasthan',
    'Punjab',
    'Pondicherry',
    'Orissa',
    'Nagaland',
    'Mizoram',
    'Meghalaya',
    'Manipur',
    'Maharashtra',
    'Madhya Pradesh',
    'Lakshyadweep'
  ];
  String? stateValue;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Image.asset(
              'assets/dlll.jpg',
              fit: BoxFit.fitWidth,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                Container(
                  decoration: CommonStyle.shadowBox(),
                  margin: const EdgeInsets.all(12),
                  child: InputDecorator(
                    decoration: CommonStyle.nameWithBorder('Personal Details'),
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          TextFormField(
                              decoration:
                                  CommonStyle.textformDecorationNoIcon('Name')),
                          const SizedBox(height: 5),
                          TextFormField(
                              decoration: CommonStyle.textformDecorationNoIcon(
                                  'Email')),
                          const SizedBox(height: 5),
                          TextFormField(
                              decoration: CommonStyle.textformDecorationNoIcon(
                                  'Contact Number')),
                          const SizedBox(height: 5),
                          TextFormField(
                              decoration: CommonStyle.textformDecorationNoIcon(
                                  'Address')),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: TextFormField(
                                    decoration:
                                        CommonStyle.textformDecorationNoIcon(
                                            'City')),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: TextFormField(
                                    decoration:
                                        CommonStyle.textformDecorationNoIcon(
                                            'Zip Code')),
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
                                    hint: const Text('select state'),
                                    // style: const TextStyle(color: Colors.amber),
                                    isExpanded: true,
                                    value: stateValue,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    items: stateItems.map((String stateItems) {
                                      return DropdownMenuItem(
                                          value: stateItems,
                                          child: Text(stateItems));
                                    }).toList(),
                                    onChanged: ((String? newValue) {
                                      setState(() {
                                        stateValue = newValue!;
                                        print(stateValue);
                                      });
                                    })),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                    decoration: CommonStyle.shadowBox(),
                    margin: const EdgeInsets.all(12),
                    child: InputDecorator(
                      decoration:
                          CommonStyle.nameWithBorder('Business Details'),
                      child: Column(
                        children: [
                          TextFormField(
                              decoration: CommonStyle.textformDecorationNoIcon(
                                  'GST Number')),
                          const SizedBox(height: 5),
                          TextFormField(
                              decoration: CommonStyle.textformDecorationNoIcon(
                                  'PAN Number')),
                        ],
                      ),
                    )),
                SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(elevation: 20),
                    child: const Text('Update'),
                  ),
                )
              ]),
            )
          ],
        ),
      ),
    );
  }
}
