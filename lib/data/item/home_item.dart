import 'package:l168/data/item/play_type_item.dart';

class HomeItem {
  final String lnm;
  final String total;
  final int pid;
  final String created;
  final bool repay;
  final List<PlayTypeItem> data;

  HomeItem({
    required this.lnm,
    required this.total,
    required this.pid,
    required this.created,
    required this.repay,
    required this.data,
  });

}
