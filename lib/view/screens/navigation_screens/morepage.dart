import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/constant/slide_right.dart';
import 'package:ganesh_marble/view/screens/navigation_screens/more_screens/my_profile_view.dart';

import 'more_screens/about_us_view.dart';
import 'more_screens/join_us_view.dart';
import 'more_screens/near_store_view.dart';
import 'more_screens/tiles_calculator_view.dart';
import 'more_screens/transport_view.dart';
import 'more_screens/workers_view.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    var pageTitle = 'More';
    return SingleChildScrollView(
      physics: const ScrollPhysics(),
      child: Container(
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.all(0),
        child: Column(children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          SlideRightRoute(page: const MyProfileView()));
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      // crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: const <Widget>[
                        Icon(
                          size: 50,
                          color: Colors.black,
                          Icons.person_pin_circle_rounded,
                        ),
                        Text(
                          'My Profile',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                          context, SlideRightRoute(page: const JoinUsView()));
                    },
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.people_alt_rounded),
                        Text(
                          'Join Us',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          SlideRightRoute(page: const TransportView()));
                    },
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.emoji_transportation_rounded),
                        Text(
                          'Transport',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                          context, SlideRightRoute(page: const WorkersView()));
                    },
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.settings_applications_sharp),
                        Text('Workers',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold))
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          SlideRightRoute(page: const NearStoreView()));
                    },
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.person_pin_circle_rounded),
                        Text(
                          'Near Store',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          SlideRightRoute(page: const TileCalculatorView()));
                    },
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.calculate_rounded),
                        Text(
                          'Tiles Calculator',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                          context, SlideRightRoute(page: const AboutView()));
                    },
                    child: Column(
                      children: const <Widget>[
                        Icon(size: 50, color: Colors.black, Icons.info_rounded),
                        Text(
                          'About Us',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {},
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.privacy_tip_rounded),
                        Text(
                          'Privacy Policy',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {},
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.bookmark_outlined),
                        Text(
                          'Legal Notice',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {},
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.calendar_today_rounded),
                        Text(
                          'Terms of Service',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {},
                    child: Column(
                      children: const <Widget>[
                        Icon(size: 50, color: Colors.black, Icons.notes_sharp),
                        Text(
                          'Faqs',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {},
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.local_shipping_rounded),
                        Text(
                          'Shipping Policy',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Card(
                  shadowColor: Colors.orange,
                  elevation: 10,
                  child: TextButton(
                    onPressed: () {},
                    child: Column(
                      children: const <Widget>[
                        Icon(
                            size: 50,
                            color: Colors.black,
                            Icons.power_settings_new_rounded),
                        Text(
                          'Logout',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ]),
      ),
    );
  }
}
