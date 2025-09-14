import 'package:flutter/material.dart';

class CommonStyle {
  static InputDecoration textformDecorationWithIcon(
      String labelText, IconData icon) {
    return InputDecoration(
      // prefix: Icon(icon, color: Colors.black),

      //enabled: true,
      contentPadding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
      ),
      labelText: labelText,
      floatingLabelAlignment: FloatingLabelAlignment.start,
      prefixIcon: Icon(icon, color: Colors.black),
    );
  }

  static InputDecoration textformDecorationNoIcon(String labelText) {
    return InputDecoration(
      contentPadding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
      ),
      labelText: labelText,
      floatingLabelAlignment: FloatingLabelAlignment.start,
    );
  }

  static customText(String txt) {
    return Text(txt,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold));
  }

  static BoxDecoration shadowBox() {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(blurRadius: 5, color: Colors.grey, offset: Offset(0, 8))
        ]);
  }

  static InputDecoration nameWithBorder(String labelTxt) {
    return InputDecoration(
        label: CommonStyle.customText(labelTxt),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)));
  }

  // static MaterialButton buildLongButton(String title, Function fun,
  //{Color color : Colors.blue.shade300, Color textColor: Colors.black}){
  //   return
  // }
}
