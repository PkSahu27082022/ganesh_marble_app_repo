import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/utilities/customDeco.dart';



class JoinUsView extends StatefulWidget {
  const JoinUsView({super.key});

  @override
  State<JoinUsView> createState() => _JoinUsViewState();
}

class _JoinUsViewState extends State<JoinUsView> {
  var joinAsItems = [
    'Manufacturer',
    'Dealer',
    'Retailer',
    'WholeSeller',
    'Transport',
    'Self Driver',
    'Workers',
    'Others'
  ];
  var stateItems = [
    'West Bengal',
    'Uttarakhand',
    'Uttar Pradesh',
    'Tripura',
    'Telangana',
    'Tamil Nadu',
    'Sikkim',
    'Rajasthan',
    'Punjab',
    'Pondicherry',
    'Orrisa',
    'Nagaland',
    'Mizoram',
    'Meghalaya',
    'Manipur',
    'Maharashtra',
    'Madhya Pradesh',
    'Lakshyadweep'
  ];
  String? stateValue;
  String? joinValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Join Us'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(children: [
          Image.asset(
            'assets/dlll.jpg',
            fit: BoxFit.fitWidth,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  decoration: CommonStyle.shadowBox(),
                  margin: const EdgeInsets.all(12),
                  child: InputDecorator(
                    decoration: InputDecoration(
                        label: CommonStyle.customText('Join Us'),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20))),
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          DropdownButtonHideUnderline(
                            child: SizedBox(
                              height: 60,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(90))),
                                child: DropdownButton(
                                    // dropdownColor: Colors.grey,
                                    hint: const Text('select profile'),
                                    isExpanded: true,
                                    value: joinValue,
                                    icon: const Icon(Icons.arrow_drop_down),
                                    items:
                                        joinAsItems.map((String joinAsItems) {
                                      return DropdownMenuItem(
                                          value: joinAsItems,
                                          child: Text(joinAsItems));
                                    }).toList(),
                                    onChanged: ((String? newValue) {
                                      setState(() {
                                        joinValue = newValue!;
                                        print(joinValue);
                                      });
                                    })),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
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
                          const SizedBox(height: 5),
                          TextFormField(
                            decoration: CommonStyle.textformDecorationNoIcon(
                                'GST Number'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(elevation: 20),
                    child: const Text('Join Us'),
                  ),
                )
              ],
            ),
          )
        ]),
      ),
    );
  }
}
