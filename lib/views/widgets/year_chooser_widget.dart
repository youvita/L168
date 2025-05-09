import 'package:flutter/material.dart';

class YearChooserWidget extends StatelessWidget {

  final ValueNotifier pageNotifier;

  const YearChooserWidget({
    super.key
    ,
    required this.pageNotifier
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            DateTime d = pageNotifier.value;
            pageNotifier.value = DateTime(d.year - 1);
          },
          icon: Image(
            image: AssetImage('assets/images/arrow_left.png'),
            fit: BoxFit.cover,
            height: 20,
          ),
        ),
        ValueListenableBuilder(
          valueListenable: pageNotifier,
          builder: (context, value, child) {
            return Text(
              '${value.year}',
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
        IconButton(
          onPressed: () {
            DateTime d = pageNotifier.value;
            pageNotifier.value = DateTime(d.year + 1);
          },
          icon: Image(
            image: AssetImage('assets/images/arrow_right.png'),
            fit: BoxFit.cover,
            height: 20,
          ),
        ),
      ],
    );
  }
}
