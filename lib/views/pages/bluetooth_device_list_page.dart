import 'dart:async';

import 'package:bluetooth_print_plus/bluetooth_print_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BluetoothDeviceListPage extends StatefulWidget {
  const BluetoothDeviceListPage({super.key});

  @override
  State<BluetoothDeviceListPage> createState() => _BluetoothDeviceListPageState();
}

class _BluetoothDeviceListPageState extends State<BluetoothDeviceListPage>
    with TickerProviderStateMixin {
  late AnimationController _refreshController;
  late AnimationController _scanController;
  bool _isScanning = false;
  bool _isBluetoothEnabled = true;

  BluetoothDevice? _device;
  late StreamSubscription<bool> _isScanningSubscription;
  late StreamSubscription<BlueState> _blueStateSubscription;
  late StreamSubscription<ConnectState> _connectStateSubscription;
  late StreamSubscription<Uint8List> _receivedDataSubscription;
  late StreamSubscription<List<BluetoothDevice>> _scanResultsSubscription;
  List<BluetoothDeviceCustom> _scanResults = [];

  @override
  void initState() {
    super.initState();
    initBluetoothPrintPlusListen();
    _refreshController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _scanController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    print('xxxxxxxxxxx...........device :${_device?.toJson().toString()}');
    print('xxxxxxxxxxx...........device :${BluetoothPrintPlus.isBlueOn}');
    print('xxxxxxxxxxx...........device :${BluetoothPrintPlus.isConnected}');
    print('xxxxxxxxxxx...........device :${BluetoothPrintPlus.isScanningNow}');
  }

  @override
  void dispose() {
    super.dispose();
    _isScanningSubscription.cancel();
    _blueStateSubscription.cancel();
    _connectStateSubscription.cancel();
    _receivedDataSubscription.cancel();
    _scanResultsSubscription.cancel();
    _scanResults.clear();
    _refreshController.dispose();
    _scanController.dispose();
  }

  Future<void> initBluetoothPrintPlusListen() async {
    /// listen scanResults
    _scanResultsSubscription = BluetoothPrintPlus.scanResults.listen((event) {
      if (mounted) {
        setState(() {
          _scanResults = event.map((e) => BluetoothDeviceCustom(
            name: e.name,
            address: e.address,
            rssi: -45,
            deviceType: e.type == 3? DeviceType.phone : DeviceType.unknown,
            connectionState: ConnectionState.disconnected,
            batteryLevel: 85,
          ),).toList();
        });
      }
    });
    /// listen isScanning
    _isScanningSubscription = BluetoothPrintPlus.isScanning.listen((event) {
      print('********** isScanning: $event **********');
      if (mounted) {
        setState(() {});
      }
    });

    /// listen blue state
    _blueStateSubscription = BluetoothPrintPlus.blueState.listen((event) {
      print('********** blueState change: $event **********');
      if (mounted) {
        setState(() {});
      }
    });

    /// listen connect state
    _connectStateSubscription = BluetoothPrintPlus.connectState.listen((event) {
      print('********** connectState change: $event **********');
      switch (event) {
        case ConnectState.connected:
          setState(() {
            if (_device == null) return;
            /*Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => FunctionPage(_device!)));*/
          });
          break;
        case ConnectState.disconnected:
          setState(() {
            _device = null;
          });
          break;
      }
    });

    /// listen received data
    _receivedDataSubscription = BluetoothPrintPlus.receivedData.listen((data) {
      print('********** received data: $data **********');

      /// do something...
    });
  }

  void _startScan() {
    if (_isScanning) return;

    setState(() => _isScanning = true);
    _scanController.repeat();
    onScanPressed();
    // Simulate scan timeout
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() => _isScanning = false);
        _scanController.stop();
      }
    });
  }

  void _stopScan() {
    setState(() => _isScanning = false);
    _scanController.stop();
    onStopPressed();
  }

  Future<void> _connectDevice(BluetoothDeviceCustom device) async {
    HapticFeedback.lightImpact();
    setState(() {
      device.connectionState = ConnectionState.connecting;
    });
    _device = BluetoothDevice(device.name, device.address);
    await BluetoothPrintPlus.connect(_device!);
    // Simulate connection delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          device.connectionState = ConnectionState.connected;
        });
      }
    });
  }

  void _disconnectDevice(BluetoothDeviceCustom device) {
    HapticFeedback.lightImpact();
    setState(() {
      device.connectionState = ConnectionState.disconnected;
    });
    BluetoothPrintPlus.disconnect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'ជ្រើសរើសម៉ាស៊ីនព្រីន',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: AnimatedBuilder(
              animation: _scanController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _scanController.value * 2 * 3.14159,
                  child: Icon(
                    _isScanning ? Icons.bluetooth_searching : Icons.bluetooth,
                    color: _isScanning ? Colors.blue : Colors.grey[600],
                  ),
                );
              },
            ),
            onPressed: _isScanning ? _stopScan : _startScan,
          ),
        ],
      ),
      body: Column(
        children: [
          // Bluetooth Status Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _isBluetoothEnabled ? Colors.blue[50] : Colors.red[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.bluetooth,
                    color: _isBluetoothEnabled ? Colors.blue : Colors.red,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isBluetoothEnabled ? 'ប៊្លូធូសបានបើក' : 'ប៊្លូធូសត្រូវបានបិទ',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        _isBluetoothEnabled
                            ? 'រួចរាល់ដើម្បីភ្ជាប់ទៅឧបករណ៍'
                            : 'បើកប៊្លូធូស ដើម្បីស្វែងរកឧបករណ៍',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _isBluetoothEnabled,
                  onChanged: (value) {
                    setState(() => _isBluetoothEnabled = value);
                  },
                ),
              ],
            ),
          ),

          // Scanning Indicator
          if (_isScanning)
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'កំពុងស្គែនរកម៉ាស៊ីនព្រីន...',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

          // Device List
          Expanded(
            child: _isBluetoothEnabled
                ? _scanResults.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _scanResults.length,
              itemBuilder: (context, index) {
                final device = _scanResults[index];
                return _buildDeviceCard(device);
              },
            )
                : _buildBluetoothDisabledState(),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(BluetoothDeviceCustom device) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: device.connectionState == ConnectionState.connected
                ? Colors.green[50]
                : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            device.deviceType.icon,
            color: device.connectionState == ConnectionState.connected
                ? Colors.green
                : Colors.grey[600],
            size: 24,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                device.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
            if (device.batteryLevel != null && device.connectionState == ConnectionState.connected)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.battery_full,
                      size: 16,
                      color: Colors.green[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${device.batteryLevel}%',
                      style: TextStyle(
                        color: Colors.green[600],
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              device.address,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildConnectionStatus(device.connectionState),
                const SizedBox(width: 12),
                _buildSignalStrength(device.rssi),
              ],
            ),
          ],
        ),
        trailing: _buildActionButton(device),
      ),
    );
  }

  Widget _buildConnectionStatus(ConnectionState state) {
    Color color;
    String text;
    IconData icon;

    switch (state) {
      case ConnectionState.connected:
        color = Colors.green;
        text = 'បានភ្ជាប់';
        icon = Icons.check_circle;
        break;
      case ConnectionState.connecting:
        color = Colors.orange;
        text = 'កំពុងភ្ជាប់...';
        icon = Icons.sync;
        break;
      case ConnectionState.disconnected:
        color = Colors.grey;
        text = 'បានផ្ដាច់';
        icon = Icons.radio_button_unchecked;
        break;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSignalStrength(int rssi) {
    int strength = ((rssi + 100) / 60 * 4).clamp(0, 4).round();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.signal_cellular_alt,
          size: 16,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 4),
        Text(
          '${strength}/4',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(BluetoothDeviceCustom device) {
    switch (device.connectionState) {
      case ConnectionState.connected:
        return ElevatedButton(
          onPressed: () => _disconnectDevice(device),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red[50],
            foregroundColor: Colors.red,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text('ផ្ដាច់'),
        );
      case ConnectionState.connecting:
        return const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        );
      case ConnectionState.disconnected:
        return ElevatedButton(
          onPressed: () => _connectDevice(device),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[50],
            foregroundColor: Colors.blue,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text('ភ្ជាប់'),
        );
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bluetooth_disabled,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'រកមិនឃើញឧបករណ៍ទេ។',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ចុចលើប៊ូតុងស្កេនដើម្បីស្វែងរកឧបករណ៍',
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBluetoothDisabledState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bluetooth_disabled,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'ប៊្លូធូសត្រូវបានបិទ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'បើកដំណើរការប៊្លូធូសដើម្បីស្វែងរកឧបករណ៍ដែលនៅជិត',
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}

Future onScanPressed() async {
  try {
    await BluetoothPrintPlus.startScan(timeout: Duration(seconds: 10));
  } catch (e) {
    print("onScanPressed error: $e");
  }
}

Future onStopPressed() async {
  try {
    BluetoothPrintPlus.stopScan();
  } catch (e) {
    print("onStopPressed error: $e");
  }
}

class BluetoothDeviceCustom {
  final String name;
  final String address;
  final int rssi;
  final DeviceType deviceType;
  ConnectionState connectionState;
  final int? batteryLevel;

  BluetoothDeviceCustom({
    required this.name,
    required this.address,
    required this.rssi,
    required this.deviceType,
    required this.connectionState,
    this.batteryLevel,
  });
}

enum DeviceType {
  phone,
  unknown,
}

enum ConnectionState {
  connected,
  connecting,
  disconnected,
}

extension DeviceTypeExtension on DeviceType {
  IconData get icon {
    switch (this) {
      case DeviceType.phone:
        return Icons.print_sharp;
      case DeviceType.unknown:
        return Icons.bluetooth;
    }
  }
}