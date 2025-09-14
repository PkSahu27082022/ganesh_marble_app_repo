import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('About Us')),
        body: Column(children: [
          Image.asset('assets/dlll.jpg'),
          Container(
              // height: MediaQuery.of(context).size.height,
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black, width: 0.9)),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _titleStyle('Ganesh Marble Tile & Granites'),
                    const Divider(
                        endIndent: 10, thickness: 2, color: Colors.black45),
                    _titleStyle('Version 0.0.06'),
                    const Divider(
                        endIndent: 10, thickness: 2, color: Colors.black45),
                    GestureDetector(
                        onTap: () {
                          _launchURLApp();
                        },
                        child: _titleStyle('Visit Website')),
                    const Divider(
                        endIndent: 10, thickness: 2, color: Colors.black45),
                    GestureDetector(
                        onTap: () {
                          _launchURLBrowser();
                        },
                        child: _titleStyle('Like us on Facebook')),
                    const Divider(
                        endIndent: 10, thickness: 2, color: Colors.black45),
                    _titleStyle('Follow us on Instagram'),
                    const Divider(
                        endIndent: 10, thickness: 2, color: Colors.black45),
                    _titleStyle('Like us on LinkedIn'),
                    const Divider(
                        endIndent: 10, thickness: 2, color: Colors.black45)
                  ]))
        ]));
  }

  _launchURLBrowser() async {
    var url = Uri.parse("https://www.google.com/");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  _launchURLApp() async {
    var url = Uri.parse("https://www.google.com/");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Widget _titleStyle(String tit) {
    return Text(tit,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500));
  }
}
