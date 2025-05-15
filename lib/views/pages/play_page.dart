import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/core/colors_util.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/views/widget_tree.dart';
import 'package:l168/views/widgets/icon_button_widget.dart';
import 'package:l168/views/widgets/text_button_widget.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../custom_icons_icons.dart';
import '../widgets/text_field_widget.dart';

class PlayPage extends StatefulWidget {

  final void Function(int) onDataChanged;
  const PlayPage({super.key, required this.onDataChanged});

  @override
  State<PlayPage> createState() => _PlayPageState();
}

class _PlayPageState extends State<PlayPage>
    with AutomaticKeepAliveClientMixin {

  final widgetTree = WidgetTree();
  final _scrollController = ItemScrollController();
  final controllerPhone = TextEditingController();
  final controllerPwd = TextEditingController();

  // Generate a list of dummy items
  final List<Map<String, dynamic>> _items = List.generate(
    200,
    (index) => {
      "id": index,
      "title": "Item $index",
      "height": Random().nextInt(150) + 50.5,
    },
  );

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10, bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  widget.onDataChanged(0);
                },
                style: FilledButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: Icon(color: appColor, CustomIcons.home),
              ),
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'VN04:10',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                        color: appColor,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(CustomIcons.down_circle, size: 18, color: appColor),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: Icon(color: appColor, CustomIcons.printer),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 3,
              right: 3,
              top: 0,
              bottom: 0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFFFFAB00),
                        style: BorderStyle.solid,
                        width: 1.0,
                      ),
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(5),
                    ),

                    child: Text('data'),
                  ),
                ),
                SizedBox(width: 2),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          5,
                                        ), // <-- Radius
                                      ),
                                      backgroundColor: buttonColor,
                                    ),
                                    child: Text(
                                      'A',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2),
                                TextButton(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        5,
                                      ), // <-- Radius
                                    ),
                                    elevation: 0,
                                    backgroundColor: Color(0xFFFFAB00),
                                  ),
                                  child: Text(
                                    'រៀល',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                TextFieldWidget(),
                                SizedBox(width: 2),
                                TextFieldWidget(),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Icon(
                                      color: Colors.black,
                                      CustomIcons.fa_long_arrow_down_thin,
                                    ),
                                  ),
                                ),
                                Expanded(child: Text('')),
                              ],
                            ),
                            Row(
                              children: [
                                TextFieldWidget(),
                                SizedBox(width: 2),
                                TextFieldWidget(),
                              ],
                            ),
                          ],
                        ),
                      ),
                      StaggeredGrid.count(
                        axisDirection: AxisDirection.down,
                        crossAxisCount: 3,
                        mainAxisSpacing: 2,
                        crossAxisSpacing: 2,
                        children: const [
                          StaggeredGridTile.count(
                            crossAxisCellCount: 1,
                            mainAxisCellCount: 1,
                            child: TextButtonWidget(text: '<<<'),
                          ),
                          StaggeredGridTile.count(
                            crossAxisCellCount: 1,
                            mainAxisCellCount: 1,
                            child: IconButtonWidget(
                              icon: CustomIcons.fa_long_arrow_left,
                            ),
                          ),
                          StaggeredGridTile.count(
                            crossAxisCellCount: 1,
                            mainAxisCellCount: 1,
                            child: IconButtonWidget(
                              icon: CustomIcons.fa_long_arrow_right,
                            ),
                          ),
                          StaggeredGridTile.count(
                            crossAxisCellCount: 1,
                            mainAxisCellCount: 1,
                            child: IconButtonWidget(
                              icon: CustomIcons.fa_long_arrow_up,
                            ),
                          ),
                          StaggeredGridTile.count(
                            crossAxisCellCount: 1,
                            mainAxisCellCount: 1,
                            child: IconButtonWidget(
                              icon: CustomIcons.fa_long_arrow_down,
                            ),
                          ),
                          StaggeredGridTile.count(
                            crossAxisCellCount: 1,
                            mainAxisCellCount: 1,
                            child: TextButtonWidget(text: '>'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(3),
          child: StaggeredGrid.count(
            axisDirection: AxisDirection.down,
            crossAxisCount: 5,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
            children: const [
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: IconButtonWidget(icon: CustomIcons.backspace_fill_up),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '7'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '8'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '9'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: IconButtonWidget(icon: CustomIcons.x_lg),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: IconButtonWidget(icon: CustomIcons.backspace_fill),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '4'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '5'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '6'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1.5,
                child: TextButtonWidget(text: '+'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: IconButtonWidget(icon: CustomIcons.backspace),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '1'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '2'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '3'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1.5,
                child: IconButtonWidget(icon: CustomIcons.ic_return),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: 'វគ្គថ្មី'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 2,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '0'),
              ),
              StaggeredGridTile.count(
                crossAxisCellCount: 1,
                mainAxisCellCount: 1,
                child: TextButtonWidget(text: '.'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void getPlaylist(String date) {
    restClient.getPlaylist(1, 20, date);
  }

  @override
  bool get wantKeepAlive => true;
}
