import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  // Initialize notifications
  Future<void> initialize() async {
    if (_initialized) return;

    // Skip initialization on web platform
    if (kIsWeb) {
      debugPrint('⚠️ NotificationService: Skipping on web platform');
      _initialized = true;
      return;
    }

    try {
      debugPrint('🔔 NotificationService: Initializing');

      // Initialize timezone
      tz.initializeTimeZones();

      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _notifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );

      _initialized = true;
      debugPrint('✅ NotificationService: Initialized successfully');
    } catch (e) {
      debugPrint('❌ NotificationService: Initialization failed - $e');
    }
  }

  // Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    debugPrint('🔔 NotificationService: Notification tapped - ${response.payload}');
    // Handle navigation based on payload
  }

  // Schedule workout reminder
  Future<void> scheduleWorkoutReminder({
    required int hour,
    required int minute,
  }) async {
    if (kIsWeb) {
      debugPrint('⚠️ NotificationService: Notifications not supported on web');
      return;
    }

    try {
      debugPrint('🔔 NotificationService: Scheduling workout reminder for $hour:$minute');

      await _notifications.zonedSchedule(
        0, // Notification ID
        'Time to Workout! 💪',
        'Your daily workout is waiting. Let\'s crush it!',
        _nextInstanceOfTime(hour, minute),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'workout_channel',
            'Workout Reminders',
            channelDescription: 'Daily workout reminder notifications',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      debugPrint('✅ NotificationService: Workout reminder scheduled');
    } catch (e) {
      debugPrint('❌ NotificationService: Failed to schedule workout reminder - $e');
    }
  }

  // Schedule meal reminder
  Future<void> scheduleMealReminder({
    required String mealType,
    required int hour,
    required int minute,
    required int id,
  }) async {
    if (kIsWeb) {
      debugPrint('⚠️ NotificationService: Notifications not supported on web');
      return;
    }

    try {
      debugPrint('🔔 NotificationService: Scheduling $mealType reminder for $hour:$minute');

      await _notifications.zonedSchedule(
        id,
        'Time for $mealType! 🍽️',
        'Don\'t forget to eat your $mealType to fuel your body!',
        _nextInstanceOfTime(hour, minute),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'meal_channel',
            'Meal Reminders',
            channelDescription: 'Daily meal reminder notifications',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      debugPrint('✅ NotificationService: $mealType reminder scheduled');
    } catch (e) {
      debugPrint('❌ NotificationService: Failed to schedule meal reminder - $e');
    }
  }

  // Schedule water reminder (every 2 hours)
  Future<void> scheduleWaterReminders() async {
    if (kIsWeb) {
      debugPrint('⚠️ NotificationService: Notifications not supported on web');
      return;
    }

    try {
      debugPrint('🔔 NotificationService: Scheduling water reminders');

      // Schedule reminders from 8 AM to 8 PM (every 2 hours)
      final hours = [8, 10, 12, 14, 16, 18, 20];
      
      for (int i = 0; i < hours.length; i++) {
        await _notifications.zonedSchedule(
          100 + i, // Unique ID for each water reminder
          'Stay Hydrated! 💧',
          'Time to drink some water. Keep your body hydrated!',
          _nextInstanceOfTime(hours[i], 0),
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'water_channel',
              'Water Reminders',
              channelDescription: 'Hydration reminder notifications',
              importance: Importance.defaultImportance,
              priority: Priority.defaultPriority,
              icon: '@mipmap/ic_launcher',
            ),
            iOS: DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }

      debugPrint('✅ NotificationService: Water reminders scheduled');
    } catch (e) {
      debugPrint('❌ NotificationService: Failed to schedule water reminders - $e');
    }
  }

  // Schedule all default reminders
  Future<void> scheduleDefaultReminders() async {
    debugPrint('🔔 NotificationService: Scheduling all default reminders');
    
    // Workout reminder at 7 AM
    await scheduleWorkoutReminder(hour: 7, minute: 0);
    
    // Meal reminders
    await scheduleMealReminder(mealType: 'Breakfast', hour: 8, minute: 0, id: 1);
    await scheduleMealReminder(mealType: 'Lunch', hour: 13, minute: 0, id: 2);
    await scheduleMealReminder(mealType: 'Dinner', hour: 19, minute: 0, id: 3);
    
    // Water reminders
    await scheduleWaterReminders();
    
    debugPrint('✅ NotificationService: All default reminders scheduled');
  }

  // Cancel all notifications
  Future<void> cancelAll() async {
    try {
      debugPrint('🔔 NotificationService: Cancelling all notifications');
      await _notifications.cancelAll();
      debugPrint('✅ NotificationService: All notifications cancelled');
    } catch (e) {
      debugPrint('❌ NotificationService: Failed to cancel notifications - $e');
    }
  }

  // Cancel specific notification
  Future<void> cancel(int id) async {
    try {
      debugPrint('🔔 NotificationService: Cancelling notification $id');
      await _notifications.cancel(id);
      debugPrint('✅ NotificationService: Notification cancelled');
    } catch (e) {
      debugPrint('❌ NotificationService: Failed to cancel notification - $e');
    }
  }

  // Show immediate notification
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    try {
      debugPrint('🔔 NotificationService: Showing notification - $title');
      
      await _notifications.show(
        id,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'general_channel',
            'General Notifications',
            channelDescription: 'General app notifications',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: payload,
      );
      
      debugPrint('✅ NotificationService: Notification shown');
    } catch (e) {
      debugPrint('❌ NotificationService: Failed to show notification - $e');
    }
  }

  // Helper to get next instance of a specific time
  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    
    return scheduledDate;
  }
}
