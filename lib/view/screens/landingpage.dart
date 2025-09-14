import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'appbar_screens/cartpage.dart';
import 'appbar_screens/searchpage.dart';
import 'appbar_screens/select_location_view.dart';
import 'navigation_screens/dealerpage.dart';
import 'navigation_screens/home.dart';
import 'navigation_screens/manufac.dart';
import 'navigation_screens/morepage.dart';
import 'navigation_screens/orderpage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentselectedTab = 0;
  final _widgetOptions = [
    const HomePagee(),
    const OrderPage(),
    const DealerPage(),
    const ManufacPage(),
    const MorePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      currentselectedTab = index;
    });
  }

  final itemsNav = <Widget>[
    const Icon(Icons.home_rounded, size: 30),
    const Icon(Icons.list_alt_rounded, size: 30),
    const Icon(Icons.person, size: 30),
    const Icon(Icons.precision_manufacturing_rounded, size: 30),
    const Icon(Icons.more_horiz_rounded, size: 30),
  ];

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);

    String pageTitle = 'Appbar';
    // var localization = Gallerylocalization
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 247, 247),
      // drawer: loginDrawer(),
      bottomNavigationBar: _bottomBar2(),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // leading: IconButton(
        //     onPressed: () {}, icon: const Icon(Icons.pin_drop_outlined)),
        // toolbarTextStyle: const TextStyle(
        //   letterSpacing: 1.0,
        // ),
        title: SizedBox(
          width:MediaQuery.of(context).size.width*0.5,
          child: DropdownSearch<String>(
            popupProps: const PopupProps.menu(
              searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(hintText: 'search country')),
              showSearchBox: true,
              showSelectedItems: true,
            ),
            items: const ['India', 'Pakistan', 'Bhutan', 'Nepal', 'Usa'],
            dropdownDecoratorProps:  DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                prefixIconColor:Colors.black,
                  isDense: true,
                  prefixIcon: const Icon(Icons.location_on_outlined,size: 28,),
                  border: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    hintStyle:theme.textTheme.titleLarge ,
                    hintText: 'Location')
            ),
          ),
        ),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const SearchPage(),
                ));
              },
              icon: const Icon(Icons.search_rounded)),
          GestureDetector(
              onTap: () {
                Navigator.of(context).push(_createRoute());
              },
              child: IconButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const CartPage(),
                    ));
                  },
                  icon: const Icon(Icons.shopping_cart))),
          PopupMenuButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notification_add_rounded),
            itemBuilder: ((context) => [
                  PopupMenuItem(
                    child: Column(
                      children: const [
                        PopupMenuItem(child: Text('Notification 1')),
                        PopupMenuItem(child: Text('Notification 2')),
                        PopupMenuItem(child: Text('Notification 3')),
                      ],
                    ),
                  ),
                ]),
          ),
        ],
      ),
      body: _widgetOptions.elementAt(currentselectedTab),
      // body: screenPages[currentselectedTab],
    );
  }

  Widget _notificationCenter() {
    return null!;
  }

  Widget _customAppBar() {
    return Container();
  }

  Widget _bottomBar2() {
    return

        // Theme(
        //   data: Theme.of(context)
        //       .copyWith(iconTheme: const IconThemeData(color: Colors.black)),
        //   child:

        BottomNavigationBar(
      // fixedColor: Colors.orange,
      // backgroundColor: Colors.orange,
      onTap: _onItemTapped,
      iconSize: 30.0,
      // showUnselectedLabels: true,
      unselectedFontSize: 20.0,

      unselectedItemColor: Colors.blueGrey,
      backgroundColor: Colors.blueGrey,

      // (currentselectedTab) =>
      //     setState(() => currentselectedTab = currentselectedTab),

      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list_alt_rounded),
          label: 'Orders',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people_alt_rounded),
          label: 'Dealers',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.precision_manufacturing_rounded),
          label: 'MFG',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.more_horiz_rounded),
          label: 'More',
        ),
      ],
      currentIndex: currentselectedTab,
      selectedItemColor: Colors.orange,
    );
  }

  // Widget _bottomBar() {
  //   return Theme(
  //       data: Theme.of(context).copyWith(
  //           iconTheme: const IconThemeData(
  //         color: Colors.black,
  //       )),
  //       child: CurvedNavigationBar(
  //         color: Colors.orange,
  //         backgroundColor: Colors.transparent,
  //         height: 50,
  //         buttonBackgroundColor: const Color.fromARGB(255, 189, 215, 236),
  //         animationCurve: Curves.easeInOutCubic,
  //         index: currentselectedTab,
  //         items: itemsNav,
  //         onTap: (currentselectedTab) =>
  //             setState(() => currentselectedTab = currentselectedTab),
  //       ));
  // }

  Route _createRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => const CartPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tweenVar = Tween(begin: begin, end: end);
        final curvedAnimatio = CurvedAnimation(parent: animation, curve: curve);
        // .chain(CurveTween(curve: curve));
        return SlideTransition(
          position: tweenVar.animate(curvedAnimatio),
          // animation.drive(tweenVar),
          child: child,
        );
      },
    );
  }
}
