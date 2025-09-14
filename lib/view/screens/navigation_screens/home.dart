import 'package:flutter/material.dart';
import 'package:ganesh_marble/gen/assets.gen.dart';

class HomePagee extends StatelessWidget {
  const HomePagee({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        // children: [_newWay('Floor Tiles')],
        children: [_gridView1(context), _gridView2(context), _gridView3(context)],
      ),
    );
  }


  Widget _gridView1(context) {
    final theme=Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Card(
          surfaceTintColor: Colors.blue,
          color: const Color.fromARGB(255, 226, 232, 235),
          margin: const EdgeInsets.all(10),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(
                  height: 5.0,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text('Floor Tiles', style:theme.textTheme.titleLarge,
                      textAlign: TextAlign.left),
                ),
                GridView.count(
                  physics: const ScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                  shrinkWrap: true,
                  children: List.generate(4, (index) {
                    return Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                            decoration: BoxDecoration(
                                //color: const Color.fromARGB(255, 238, 183, 183),
                                borderRadius: BorderRadius.circular(10)),
                            child: Stack(children: <Widget>[
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10)),
                                child:Assets.floorTile3.image()),
                               Positioned(
                                  bottom: 20.0,
                                  right: 0,
                                  left: 0,
                                  child: Chip(
                                      label: Text('Details of the product',style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w500),),
                                      side: const BorderSide(strokeAlign: 0.5)))
                            ])));
                  }),
                ),
              ]),
        ),
      ],
    );
  }

  Widget _gridView2(context) {
    final theme=Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Card(
          borderOnForeground: true,
          color: const Color.fromARGB(255, 226, 232, 235),
          margin: const EdgeInsets.all(10),
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 5.0),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    'Digital Wall Tiles', style:theme.textTheme.titleLarge,
                    textAlign: TextAlign.left,
                  ),
                ),
                GridView.count(
                  physics: const ScrollPhysics(),
                  //cacheExtent: 10.0,
                  crossAxisCount: 2,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                  shrinkWrap: true,
                  children: List.generate(2, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10)),
                        child: Stack(
                          children: <Widget>[
                            Assets.tile1.image(),
                             Positioned(
                                bottom: 20.0,
                                right: 0,
                                left: 0,
                                child: Chip(
                                    label: Text('Details of the product',style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w500)),
                                    side: const BorderSide(strokeAlign: 0.5
                                        // StrokeAlign.outside

                                        )))
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ]),
        ),
      ],
    );
  }

  Widget _gridView3(context) {
    final theme=Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Card(
          borderOnForeground: true,
          color: const Color.fromARGB(255, 226, 232, 235),
          // decoration: BoxDecoration(
          //   borderRadius: BorderRadius.circular(10),
          //   color: const Color.fromARGB(255, 216, 207, 207),
          // ),
          margin: const EdgeInsets.all(10),
          //padding: const EdgeInsets.all(10),

          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // textDirection: TextDirection.ltr,
              children: <Widget>[
                const SizedBox(
                  height: 5.0,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    'Parking Tiles', style:theme.textTheme.titleLarge,
                    textAlign: TextAlign.left,
                  ),
                ),
                GridView.count(
                  physics: const ScrollPhysics(),
                  //cacheExtent: 10.0,
                  crossAxisCount: 2,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                  shrinkWrap: true,
                  children: List.generate(2, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        decoration: BoxDecoration(
                            // color: Colors.amber,
                            borderRadius: BorderRadius.circular(10)),
                        child: Stack(
                          children: <Widget>[
                            Assets.floorTile3.image(),
                             Positioned(
                                bottom: 20.0,
                                right: 0,
                                left: 0,
                                child: Chip(
                                    label: Text('Details of the product',style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w500)),
                                    side: const BorderSide(strokeAlign: 0.5
                                        )))
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ]),
        ),
      ],
    );
  }

  // List _photos(BuildContext context) {
  //   return [
  //     (assetName: 'path',
  //     title : 'jo bhi mann kre',
  //     subtitle: 'ye subtitle',),
  //     (assetName: 'path',
  //     title : 'jo bhi mann kre',
  //     subtitle: 'ye subtitle',)
  //   ];
  // }
}
