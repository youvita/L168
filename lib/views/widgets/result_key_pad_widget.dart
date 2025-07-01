import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/views/widgets/buttons/text_button_widget.dart';

import '../../../custom_icons_icons.dart';
import 'icon_button_widget.dart';

class ResultKeypadWidget extends StatefulWidget {

  final Function(String?)? onPressed;

  const ResultKeypadWidget({
    super.key, this.onPressed
  });

  @override
  State<ResultKeypadWidget> createState() => _ResultKeypadWidgetState();
}

class _ResultKeypadWidgetState extends State<ResultKeypadWidget> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 3, right: 3, bottom: 10),
      child: StaggeredGrid.count(
        axisDirection: AxisDirection.down,
        crossAxisCount: 9,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
        children: [
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '7', onPressed: (){
              inputText('7');
            },),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '8', onPressed: (){
              inputText('8');
            },),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '9', onPressed: (){
              inputText('9');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '4', onPressed: (){
              inputText('4');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '5', onPressed: (){
              inputText('5');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '6', onPressed: (){
              inputText('6');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '1', onPressed: (){
              inputText('1');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '2', onPressed: (){
              inputText('2');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '3', onPressed: (){
              inputText('3');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 6,
            mainAxisCellCount: 2,
            child: TextButtonWidget(text: '0', onPressed: (){
              inputText('0');
            }),
          ),
          StaggeredGridTile.count(
            crossAxisCellCount: 3,
            mainAxisCellCount: 2,
            child: IconButtonWidget(icon: CustomIcons.backspace_fill, onPressed: () {
              inputText(null);
            },),
          ),
        ],
      ),
    );
  }

  void inputText(String? text) {
    widget.onPressed!(text);
  }

}
