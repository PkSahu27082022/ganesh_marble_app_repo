import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  var pageTitle = 'More';
  String dropValue1 = 'All';
  String dropValue2 = ' ';
  var items1 = ['All', 'Pending', 'Completed', 'Cancelled'];
  var items2 = [' ', 'All'];
  bool listChange = false;
  @override
  Widget build(BuildContext context) {
    //var pageTitle = 'Order';
    return Scaffold(
      //backgroundColor: Color.fromARGB(255, 192, 226, 207),
      // drawer: loginDrawer(),
      // bottomNavigationBar: bottomAppBar(),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Row(
            children: [
              Expanded(
                  flex: 1,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton(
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
                  'There are no orders yet.',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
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
