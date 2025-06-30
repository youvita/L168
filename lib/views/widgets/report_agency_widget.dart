import 'package:flutter/material.dart';
import 'package:l168/data/model/channel_model.dart';

import '../../data/core/colors_util.dart';
import '../../data/model/agency_report_model.dart';

class ReportAgencyWidget extends StatelessWidget {
  const ReportAgencyWidget({
    super.key,
    required this.model,
    this.onPressed
  });

  final AgencyReportModel? model;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Text(model?.name??'', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w400),),
          Expanded(child: Text(' (${model?.amount??0})', style: TextStyle(color: Colors.black38, fontSize: 12, fontWeight: FontWeight.normal),)),
          Text('${model?.total.toStringAsFixed(0)??0}៛', style: TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.w400),),
          Icon(Icons.keyboard_arrow_right,color: Colors.black38,)
        ],
      ),
    );
  }
}
