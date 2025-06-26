import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:l168/data/item/home_item.dart';
import 'package:l168/data/model/home_model.dart';
import 'package:l168/data/model/play_model.dart';

import '../item/play_type_item.dart';

class HomeNotifier extends ChangeNotifier {
  List<HomeItem> items = [];

  void add(HomeModel item) {
    final o = item;
    items.insert(
      0,
      HomeItem(
        lnm: o.lnm,
        total: o.total.toStringAsFixed(0),
        pid: o.pid,
        created: DateFormat('hh:mm a').format(o.created),
        repay: o.repay,
        data: _preparePlaylistNum(o.data),
      ),
    );
    notifyListeners();
  }

  void adds(List<HomeModel> list) {
    for (final o in list) {
      items.add(
        HomeItem(
          lnm: o.lnm,
          total: o.total.toStringAsFixed(0),
          pid: o.pid,
          created: DateFormat('hh:mm a').format(o.created),
          repay: o.repay,
          data: _preparePlaylistNum(o.data),
        ),
      );
    }
    notifyListeners();
  }

  void removeAll() {
    items.clear();
    notifyListeners();
  }

  List<PlayTypeItem> _preparePlaylistNum(List<PlayModel> list) {
    List<PlayTypeItem> groupList = [];
    final linkedHashMap = <String, List<PlayModel>>{};
    for (PlayModel o in list) {
      final cnm = o.cnm;
      if (!linkedHashMap.containsKey(cnm)) {
        linkedHashMap[cnm!] = [];
      }
      linkedHashMap[cnm]?.add(o);
    }

    for (String name in linkedHashMap.keys) {
      groupList.add(PlayTypeItem(type: 1, name: name, model: null));
      for (PlayModel o in linkedHashMap[name]!) {
        groupList.add(PlayTypeItem(type: 2, name: null, model: o));
      }
    }
    return groupList;
  }


}
