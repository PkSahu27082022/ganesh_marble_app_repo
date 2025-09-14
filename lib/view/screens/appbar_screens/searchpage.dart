import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    var searchController = TextEditingController(text: '');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: GestureDetector(
          child: TextFormField(
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Search Products...'),
            controller: searchController,

            //style: TextStyle(fontSize: 42),
          ),
          // onTap: GesterDec function goes here master,
        ),
      ),
    );
  }

  //   Widget _loading() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: const <Widget>[
  //       SizedBox(
  //         height: 20,
  //       ),
  //       CircularProgressIndicator(),
  //       Text('\t\tSearching...')
  //     ],
  //   );
  // }
}
