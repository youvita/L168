import 'package:flutter/material.dart';

class DateChooserWidget extends StatelessWidget {

  final ValueNotifier<DateTime> pageNotifier;

  const DateChooserWidget({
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
            pageNotifier.value = DateTime(d.year, d.month - 1);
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
              '${_monthName(value.month)} ${value.year}',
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
            pageNotifier.value = DateTime(d.year, d.month + 1);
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

  String _monthName(int monthNumber) {
    return [
      'មករា',
      'កុម្ភៈ',
      'មីនា',
      'មេសា',
      'ឧសភា',
      'មិថុនា',
      'កក្កដា',
      'សីហា',
      'កញ្ញា',
      'តុលា',
      'វិច្ឆិកា',
      'ធ្នូ',
    ][monthNumber - 1];
  }
}
