import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Username field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: controller.usernameController.value,
                decoration: const InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Save button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text("Save Profile"),
                onPressed: controller.editUsername,
              ),
            ),

            // Password (mock)
            ListTile(
              title: const Text("Password"),
              trailing: TextButton(
                onPressed: () {
                  Get.snackbar("Coming Soon", "Password change feature not implemented yet.");
                },
                child: const Text("Change"),
              ),
            ),

            // Birthdate
            ListTile(
              title: const Text("Birthdate"),
              subtitle: Obx(() => Text(
                    controller.birthdate.value.isEmpty ? "Not set" : controller.birthdate.value,
                  )),
            ),

            const Divider(),

            // Settings Toggles
            Obx(() => SwitchListTile(
                  title: const Text("Analog Clock"),
                  value: controller.isAnalogClock.value,
                  onChanged: (_) => controller.toggleClockType(),
                )),
            Obx(() => SwitchListTile(
                  title: const Text("Dark Theme"),
                  value: controller.isDarkTheme.value,
                  onChanged: (val) => controller.toggleTheme(val),
                )),
            Obx(() => SwitchListTile(
                  title: const Text("Alternate Home Page Theme"),
                  value: controller.useAltHomeTheme.value,
                  onChanged: (val) => controller.toggleHomeTheme(val),
                )),

            const Divider(),

            // Logout
            ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              onPressed: controller.onLogout,
              label: const Text("Logout"),
            ),
            const SizedBox(height: 10),

            // Delete Account
            ElevatedButton.icon(
              icon: const Icon(Icons.delete_forever),
              onPressed: controller.onDeleteAccount,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              label: const Text("Delete Account"),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}