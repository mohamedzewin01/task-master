import 'package:easacc_task/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'network_devices_dropdown.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: const Text("Settings", style: TextStyle(color: Colors.white)),
        ),
        backgroundColor: Color(0xff20344b),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Enter a URL to load in WebView",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: controller.urlController,
              decoration: InputDecoration(
                labelText: "Website URL",
                border: OutlineInputBorder(),
              ),
              //onChanged: (value) => controller.saveUrl(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.saveUrl();
              },
              child: const Text(
                "Save URL",
                style: TextStyle(color: Color(0xff20344b)),
              ),
            ),
            const SizedBox(height: 20),
            Container(
                height: 300,
                child: NetworkDeviceDropdown()),
          ],
        ),
      ),
    );
  }
}
