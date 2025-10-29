import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _flutterLocal = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    tzdata.initializeTimeZones();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _flutterLocal.initialize(settings);
  }

  Future<void> showImmediate(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'prakruti_channel',
      'Prakruti Reminders',
      channelDescription: 'Reminders to follow your routine',
      importance: Importance.max,
      priority: Priority.high,
    );
    await _flutterLocal.show(0, title, body, NotificationDetails(android: androidDetails));
  }

  Future<void> scheduleInMinutes(String title, String body, int minutes) async {
    final scheduled = tz.TZDateTime.now(tz.local).add(Duration(minutes: minutes));
    const androidDetails = AndroidNotificationDetails(
      'prakruti_channel',
      'Prakruti Reminders',
      channelDescription: 'Reminders to follow your routine',
      importance: Importance.max,
      priority: Priority.high,
    );
    await _flutterLocal.zonedSchedule(
      0,
      title,
      body,
      scheduled,
      NotificationDetails(android: androidDetails),
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}
