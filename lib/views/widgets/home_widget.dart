
import 'package:flutter/material.dart';
import 'package:l168/data/item/home_item.dart';
import 'package:l168/views/widgets/home_num_widget.dart';

class HomeWidget extends StatelessWidget {

  final HomeItem model;

  const HomeWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Give each item a random background color
      color: Colors.white,
      key: ValueKey(model.pid),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              model.lnm,
              style: TextStyle(color: Colors.black),
            ),
            ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: model.data.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final item = model.data[index];
                return HomeNumWidget(model: item);
              },
            ),
            Divider(color: Color(0xFFCCCCCC), height: 0.5),
            Text(
              model.total,
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
            ),
            Text(
              model.created,
              style: TextStyle(color: Color(0xFF838383), fontWeight: FontWeight.normal, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
