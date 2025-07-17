
import 'package:flutter/material.dart';

class ResultNormalWidget extends StatelessWidget {
  final String name;
  final String? digit2;
  final String? digit3;
  final Color? color;
  final bool isMulti;
  const ResultNormalWidget({
    super.key,
    required this.name,
    required this.digit2,
    required this.digit3,
    required this.color,
    required this.isMulti,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      color: color,
      elevation: 0,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              color: color,
              margin: EdgeInsets.only(bottom: 5),
              alignment: Alignment.center,
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              (digit2 == null) ? !isMulti? '**':'**  |  **  |  ** |  **' : digit2!.replaceAll(',', '   |   '),
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              (digit3 == null) ? !isMulti? '***':'***  |  *** |  ***' : digit3!.replaceAll(',', '   |   '),
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
