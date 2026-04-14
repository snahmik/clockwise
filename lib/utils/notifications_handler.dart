import 'dart:io';
import 'package:computing_project/widgets/action_dialog.widget.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:get/get.dart';
import 'package:app_settings/app_settings.dart';

class NotificationsHandler {
  FlutterLocalNotificationsPlugin? _notificationsPlugin;
  static final NotificationsHandler instance = NotificationsHandler._();

  NotificationsHandler._();

  Future<FlutterLocalNotificationsPlugin> getNotificationsPlugin() async {
    if (_notificationsPlugin != null) return _notificationsPlugin!;

    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Kuala_Lumpur'));
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    _notificationsPlugin = FlutterLocalNotificationsPlugin();
    await _notificationsPlugin!.initialize(initializationSettings);

    return _notificationsPlugin!;
  }

  Future<void> requestNotificationPermission() async {
    final notificationsPlugin = await getNotificationsPlugin();
    if (Platform.isAndroid) {
      final androidPlugin =
          notificationsPlugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      final bool? granted =
          await androidPlugin?.requestExactAlarmsPermission();
      if (granted != true) {
        Get.dialog(ActionDialogWidget(
          title: "Notification Permission",
          body: const Text(
              "Please grant notification permission to receive reminders for your tasks."),
          actionText: "Open Settings",
          onActionPressed: () {
            AppSettings.openAppSettings(type: AppSettingsType.notification);
          },
        ));
      }
    }
  }

  Future<void> showNotification(int id, String title, String body) async {
    final notificationsPlugin = await getNotificationsPlugin();
    await notificationsPlugin.show(
      id,
      title,
      body,
      const NotificationDetails(
          android: AndroidNotificationDetails(
              'instant_notification_channel_id', 'Instant Notifications')),
    );
  }

  Future<void> scheduleNotification(
      int id, String title, String body, DateTime dateTime) async {
    final notificationsPlugin = await getNotificationsPlugin();
    await notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(dateTime, tz.getLocation('Asia/Kuala_Lumpur')),
      const NotificationDetails(
          android: AndroidNotificationDetails(
        'scheduled_notification_channel_id',
        'Scheduled Notifications',
        importance: Importance.max,
        priority: Priority.high,
      )),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  Future<void> scheduleRepeatingNotification(int id, String title, String body,
      DateTime startDate, Duration interval, DateTime dueDate) async {
    final notificationsPlugin = await getNotificationsPlugin();
    DateTime adjustedStartDate = DateTime(startDate.year, startDate.month, startDate.day, dueDate.hour, dueDate.minute);

    List<DateTime> dateTimes = [];
    while (adjustedStartDate.isBefore(dueDate)) {
      dateTimes.add(adjustedStartDate);
      adjustedStartDate = adjustedStartDate.add(interval);
    }

    for (DateTime dateTime in dateTimes) {
      scheduleNotification(id, title, body, dateTime);
    }

    print("scheduled Notifications: ${notificationsPlugin.pendingNotificationRequests}");
  }
}
