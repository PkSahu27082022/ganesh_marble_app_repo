import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/utilities/custom_expanded.dart';
import 'package:ganesh_marble/model/dealer_view_model.dart';



class DealerPage extends StatefulWidget {
  const DealerPage({super.key});

  @override
  State<DealerPage> createState() => _DealerPageState();
}

class _DealerPageState extends State<DealerPage> {
  List<DealerViewMod> variousData = [
    DealerViewMod(
        dealerLocation: 'companyLocation1',
        dealerName: 'companyName1',
        dealerImageUrl: 'shshs.com'),
    DealerViewMod(
        dealerLocation: 'companyLocation2',
        dealerName: 'companyName2',
        dealerImageUrl: 'shshs.com'),
    DealerViewMod(
        dealerLocation: 'companyLocation2',
        dealerName: 'companyName2',
        dealerImageUrl: 'shshs.com'),
  ];

  @override
  Widget build(BuildContext context) {
    var pageTitle = 'Dealer';
    return Scaffold(
      body: ListView.builder(
        itemCount: variousData.length,
        itemBuilder: (context, index) {
          return Card(
            child: CusExpan.customInfoBox(context,
                companyName: 'companyName',
                companyLocation: 'companyLocation',
                assetName: 'dl'),
          );
        },
      ),

      // CusExpan.customInfoBox(context,
      //     companyName: 'companyName',
      //     companyLocation: 'companyLocation',
      //     assetName: 'dlll'),

      // child: Container(
      //     //width: MediaQuery.of(context).size.width,
      //     margin: const EdgeInsets.all(5),
      //     decoration:
      //         BoxDecoration(border: Border.all(color: Colors.black38)),
      //     child: Expanded(
      //         child: TextButton(
      //             onPressed: () {},
      //             child: Column(children: [
      //               Image.asset('assets/dlll.jpg', fit: BoxFit.fill),
      //               Column(
      //                   mainAxisAlignment: MainAxisAlignment.start,
      //                   children: const [
      //                     Text(
      //                       'Text1',
      //                       style: TextStyle(
      //                           fontSize: 20, fontWeight: FontWeight.bold),
      //                     ),
      //                     Text('Text2'),
      //                   ])
      //             ]))))
    );
  }
}
