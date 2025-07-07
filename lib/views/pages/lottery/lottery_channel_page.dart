import 'dart:collection';

import 'package:flutter/material.dart';

import '../../../data/core/colors_util.dart';
import '../../../data/di/app_module.dart';
import '../../../data/model/channel_model.dart';
import '../../../data/model/lottery_model.dart';

class LotteryChannelPage extends StatelessWidget {

  const LotteryChannelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DataTableScreen();
  }
}

class DataTableScreen extends StatefulWidget {
  const DataTableScreen({super.key});

  @override
  State<DataTableScreen> createState() => _DataTableScreenState();
}

class _DataTableScreenState extends State<DataTableScreen> {

  late List<LotteryModel> lotteries;
  final lotteryItems = List<PopupMenuItem<int>>.empty(growable: true);
  final channelsInfo = HashMap<int, List<ChannelModel>?>();
  List<ChannelModel> channels = List<ChannelModel>.empty(growable: true);
  LotteryModel? selectedLottery;

  @override
  void initState() {
    _getLotteries();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: GestureDetector(
          onTapDown: (TapDownDetails details) {
            _showPopupMenu(details.globalPosition);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                selectedLottery?.lnm??'',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Icon(Icons.arrow_drop_down_sharp, color: Colors.black,)
            ],
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //_buildHeader(),
            _buildDataTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[700]!, Colors.blue[500]!],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.table_chart,
            size: 48,
            color: Colors.white,
          ),
          SizedBox(height: 12),
          Text(
            'តារាងទិន្នន័យ',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'ការបង្ហាញទិន្នន័យលេខ',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataTable() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16, horizontal: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: channels.length,
            itemBuilder: (context, index) {
              return _buildTableRow(channels[index], index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          _buildHeaderCell('បង្ហាញ', flex: 2),
          _buildHeaderCell('ប៉ុស្តិ៍', flex: 4),
          _buildHeaderCell('ប៉ុស្តិ៍ដើម', flex: 3),
          _buildHeaderCell('2លេខ', flex: 2),
          _buildHeaderCell('3លេខ', flex: 2),
          _buildHeaderCell('4លេខ', flex: 2),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
      ),
    );
  }

  Widget _buildTableRow(ChannelModel data, int index) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: index % 2 == 0 ? Colors.white : Colors.grey[50],
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Color indicator + first column
          Expanded(
            flex: 2,
            child: Switch(
              value: data.display,
              onChanged: (bool value) {
                setState(() {
                  data.display = value;
                });
                _toggleChannel(data);
              },
              activeColor: Colors.white,
              activeTrackColor: Colors.blue[400],
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.pink[300],
              materialTapTargetSize:
              MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: Text(
              data.cnm,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
                        ),
            ),),
          // Second column
          Expanded(
            flex: 3,
            child: Text(
              data.org,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[500],
              ),
            ),
          ),

          // Third column
          Expanded(
            flex: 2,
            child: Center(
              child: _buildValueChip(data.digit2),
            ),
          ),

          // Fourth column
          Expanded(
            flex: 2,
            child: Center(
              child: _buildValueChip(data.digit3),
            ),
          ),

          // Fifth column
          Expanded(
            flex: 2,
            child: Center(
              child: _buildValueChip(data.digit4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildValueChip(int value) {
    Color backgroundColor;
    Color textColor;

    if (value == 0) {
      backgroundColor = Colors.red[50]!;
      textColor = Colors.red[700]!;
    } else if (value == 1) {
      backgroundColor = Colors.blue[50]!;
      textColor = Colors.blue[700]!;
    } else if (value == 2) {
      backgroundColor = Colors.orange[50]!;
      textColor = Colors.orange[700]!;
    } else if (value == 3) {
      backgroundColor = Colors.purple[50]!;
      textColor = Colors.purple[700]!;
    } else if (value == 4) {
      backgroundColor = Colors.green[50]!;
      textColor = Colors.green[700]!;
    }  else if (value == 5) {
      backgroundColor = Colors.cyan[50]!;
      textColor = Colors.cyan[700]!;
    }  else if (value == 6) {
      backgroundColor = Colors.teal[50]!;
      textColor = Colors.tealAccent[700]!;
    } else {
      backgroundColor = Colors.grey[100]!;
      textColor = Colors.grey[700]!;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'x$value',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  void _getLotteries() {
    restClient.getLotteries().then((res) {
      lotteries = res.data!;
      for (var lottery in res.data!) {
        final item = PopupMenuItem(
          value: lottery.lid,
          child: Center(
            child: Text(
              lottery.lnm,
              style: TextStyle(
                color: appColor,
              ),
            ),
          ),
        );
        lotteryItems.add(item);
      }
      var o = res.data?.elementAt(0);
      if(o != null) {
        setState(() {
          selectedLottery = o;
        });
        _getChannels(o.lid);
      }
    });
  }

  void _getChannels(int lid) {
    restClient.getChannelByLotteryId(lid).then((res) {
      channelsInfo.putIfAbsent(lid, () => res.data);
      setState(() {
        channels = res.data!;
      });
    });
  }

  void _toggleChannel(ChannelModel obj) {
    restClient.toggleChannel(obj.id);
  }

  void _showPopupMenu(Offset offset) async {
    double left = offset.dx;
    double top = offset.dy;
    await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(left * 0.8, top * 1.5, left, 0),
      items: lotteryItems,
      elevation: 8.0,
    ).then((value) {
      final lottery = lotteries.firstWhere((element) => element.lid == value);
      if (value != null) {
        setState(() {
          selectedLottery = lottery;
        });
        _getChannels(lottery.lid);
      }
    });
  }

}

// Data model class
class TableRowData {
  final String firstColumn;
  final String secondColumn;
  final Color color;
  final String thirdColumn;
  final String fourthColumn;
  final String fifthColumn;

  TableRowData(
      this.firstColumn,
      this.secondColumn,
      this.color,
      this.thirdColumn,
      this.fourthColumn,
      this.fifthColumn,
      );
}