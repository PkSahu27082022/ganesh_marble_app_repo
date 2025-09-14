import 'package:flutter/material.dart';

class CusExpan {
  static InputDecoration buildinputDecoration(String labelText, IconData icon) {
    return InputDecoration(
      contentPadding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
      ),
      labelText: labelText,
      floatingLabelAlignment: FloatingLabelAlignment.center,
      prefixIcon: Icon(icon, color: Colors.black),
    );
  }

  static Widget customInfoBox(BuildContext context,
      {required String companyName,
      required String companyLocation,
      required String assetName}) {
    return Container(
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(border: Border.all(color: Colors.black38)),
      child: TextButton(
          onPressed: () {},
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/$assetName.jpg', fit: BoxFit.fill),
              Text(
                companyName,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 30),
              ),
              Text(
                companyLocation,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                    fontSize: 15),
              )
            ],
          )),
    );
  }
}
