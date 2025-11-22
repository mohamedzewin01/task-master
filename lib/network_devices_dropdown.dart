import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class NetworkDeviceDropdown extends StatefulWidget {
  const NetworkDeviceDropdown({super.key});

  @override
  State<NetworkDeviceDropdown> createState() => _NetworkDeviceDropdownState();
}

class _NetworkDeviceDropdownState extends State<NetworkDeviceDropdown> {
  List<String> bluetoothDevices = [];
  List<String> wifiNetworks = [];
  List<String> otherDevices = [];

  String? selectedBluetooth;
  String? selectedWiFi;
  String? selectedOther;

  @override
  void initState() {
    super.initState();
    requestPermissionsAndScan();
  }

  void requestPermissionsAndScan() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ].request();

    bool allGranted = statuses.values.every((status) => status.isGranted);

    if (allGranted) {
      scanBluetoothDevices();
      scanWiFiDevices();
      // scanOtherDevices(); // يمكن تفعيلها لاحقًا لمسح أجهزة الشبكة
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("All permissions are required to scan devices"),
        ),
      );
    }
  }
  // مسح البلوتوث
  void scanBluetoothDevices() async {
    try {
      setState(() {
        bluetoothDevices.clear();
      });

      FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));

      var subscription = FlutterBluePlus.scanResults.listen((results) {
        for (var r in results) {
          String name = r.device.name.isNotEmpty ? r.device.name : r.device.id.toString();
          if (!bluetoothDevices.contains(name)) {
            setState(() {
              bluetoothDevices.add(name);
            });
          }
        }
      });

      await Future.delayed(const Duration(seconds: 5));
      await FlutterBluePlus.stopScan();
      await subscription.cancel();
    } catch (e) {
      debugPrint("Error scanning Bluetooth devices: $e");
    }
  }

  // مسح شبكات Wi-Fi
  void scanWiFiDevices() async {
    final info = NetworkInfo();
    String? wifiName = await info.getWifiName();
    if (wifiName != null && !wifiNetworks.contains(wifiName)) {
      setState(() {
        wifiNetworks.add(wifiName);
      });
    }
  }

  // مسح شبكة لاكتشاف أجهزة (مثل طابعات الشبكة)
  // void scanOtherDevices() async {
  //   final info = NetworkInfo();
  //   String? ip = await info.getWifiIP(); // IP الحالي
  //   if (ip == null) return;
  //
  //   String subnet = ip.substring(0, ip.lastIndexOf('.')); // subnet
  //   List<Future> futures = [];
  //
  //   for (int i = 1; i <= 254; i++) {
  //     String testIp = '$subnet.$i';
  //     futures.add(_pingDevice(testIp));
  //   }
  //
  //   await Future.wait(futures);
  // }

  // Future<void> _pingDevice(String ip) async {
  //   try {
  //     final result = await InternetAddress(ip).ping(timeout: const Duration(milliseconds: 500));
  //     if (result.isNotEmpty) {
  //       String name = "Network Device: $ip";
  //       if (!otherDevices.contains(name)) {
  //         setState(() {
  //           otherDevices.add(name);
  //         });
  //       }
  //     }
  //   } catch (_) {
  //     // تجاهل الأخطاء
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Bluetooth
          DropdownButton<String>(
            hint: const Text("Select Bluetooth Device"),
            value: selectedBluetooth,
            items: bluetoothDevices.map((device) {
              return DropdownMenuItem(
                value: device,
                child: Text(device),
              );
            }).toList(),
            onChanged: (device) {
              setState(() {
                selectedBluetooth = device;
              });
            },
          ),
          if (selectedBluetooth != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Selected Bluetooth: $selectedBluetooth"),
            ),

          const SizedBox(height: 20),
          // Wi-Fi
          DropdownButton<String>(
            hint: const Text("Select Wi-Fi Network"),
            value: selectedWiFi,
            items: wifiNetworks.map((network) {
              return DropdownMenuItem(
                value: network,
                child: Text(network),
              );
            }).toList(),
            onChanged: (network) {
              setState(() {
                selectedWiFi = network;
              });
            },
          ),
          if (selectedWiFi != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Selected Wi-Fi: $selectedWiFi"),
            ),

          const SizedBox(height: 20),
          // Other Devices
          // DropdownButton<String>(
          //   hint: const Text("Select Network Device"),
          //   value: selectedOther,
          //   items: otherDevices.map((device) {
          //     return DropdownMenuItem(
          //       value: device,
          //       child: Text(device),
          //     );
          //   }).toList(),
          //   onChanged: (device) {
          //     setState(() {
          //       selectedOther = device;
          //     });
          //   },
          // ),
          // if (selectedOther != null)
          //   Padding(
          //     padding: const EdgeInsets.all(8.0),
          //     child: Text("Selected Device: $selectedOther"),
          //   ),
        ],
      ),
    );
  }
}
