import 'package:dime_flutter/dime_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:immortal/immortal.dart';
import 'package:lilafestivalapp/models/event.dart';
import 'package:lilafestivalapp/models/festival_config.dart';
import 'package:lilafestivalapp/models/my_schedule.dart';
import 'package:lilafestivalapp/models/theme.dart';
import 'package:lilafestivalapp/services/notifications/notifications.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:optional/optional.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../test_data.dart';
import '../test_utils.dart';
import 'notifications_test.mocks.dart';

@GenerateMocks([FlutterLocalNotificationsPlugin, FlutterTimezone])
final MockFlutterLocalNotificationsPlugin notificationsPlugin =
    MockFlutterLocalNotificationsPlugin();

final testThemeData = ThemeData.dark();
const testColor = Colors.black;
final testFestivalTheme = FestivalTheme(
  theme: testThemeData,
  aboutTheme: testThemeData,
  menuTheme: testThemeData,
  historyTheme: testThemeData,
  primaryButton: ({required label, required onPressed}) => Container(),
  notificationColor: Colors.red,
  bannerBackgroundColor: testColor,
  bannerTextStyle: const TextStyle(),
  shimmerColor: testColor,
);

class TestModule extends BaseDimeModule {
  @override
  void updateInjections() {
    addSingle<FlutterLocalNotificationsPlugin>(notificationsPlugin);
    addSingle<FestivalTheme>(testFestivalTheme);
    addSingle<FestivalConfig>(testFestivalConfig);
  }
}

class NotificationDetailsMatcher extends Matcher {
  @override
  Description describe(Description description) =>
      description.add('matches NotificationDetails');

  @override
  bool matches(dynamic item, Map matchState) {
    if (!(item is NotificationDetails)) {
      return false;
    }
    final android = item.android;
    return android != null &&
        android.channelId == 'event_notification' &&
        android.channelName == 'Gig Reminder' &&
        android.channelDescription == 'Notifications to remind of liked gigs' &&
        android.importance == Importance.max &&
        android.priority == Priority.high &&
        android.color == Colors.red;
  }
}

const notifications = Notifications();
final testSchedule = MySchedule.fromJson({
  'event0': 0,
  'event1': 1,
  'event2': 2,
  'event4': 4,
  'event5': 5,
});
final startDate = DateTime(DateTime.now().year + 1, 8, 1, 20, 0);
// Scheduled + pending
final event1 = Event(
  bandName: 'band1',
  id: 'event1',
  stage: 'stage',
  start: Optional.of(startDate),
  end: const Optional.empty(),
);
// Scheduled, not pending
final event2 = Event(
  bandName: 'band2',
  id: 'event2',
  stage: 'stage',
  start: Optional.of(startDate.add(const Duration(hours: 1))),
  end: const Optional.empty(),
);
// Not scheduled, pending
final event3 = Event(
  bandName: 'band3',
  id: 'event3',
  stage: 'stage',
  start: Optional.of(startDate.add(const Duration(hours: 2))),
  end: const Optional.empty(),
);
// Rescheduled + pending
final event4 = Event(
  bandName: 'band4',
  id: 'event4',
  stage: 'stage',
  start: Optional.of(startDate.add(const Duration(hours: 3))),
  end: const Optional.empty(),
);
// Past + pending
final event5 = Event(
  bandName: 'band5',
  id: 'event5',
  stage: 'stage',
  start: Optional.of(DateTime.now().subtract(const Duration(days: 1))),
  end: const Optional.empty(),
);
final testEvents = ImmortalList([event1, event2, event3, event4, event5]);
final testPendingNotifications = <PendingNotificationRequest>[
  PendingNotificationRequest(
    1,
    null,
    null,
    '{"band":"band1","id":"event1","hash":${event1.hashCode}}',
  ),
  PendingNotificationRequest(
    3,
    null,
    null,
    '{"band":"band3","id":"event3","hash":${event3.hashCode}}',
  ),
  const PendingNotificationRequest(
    4,
    null,
    null,
    '{"band":"band4","id":"event4","hash":-1}',
  ),
  const PendingNotificationRequest(
    5,
    null,
    null,
    '{"band":"band5","id":"event5","hash":-1}',
  ),
  const PendingNotificationRequest(6, null, null, null),
  const PendingNotificationRequest(7, null, null, 'invalid'),
];

void main() {
  group('Notifications', () {
    setUpAll(() {
      dimeInstall(TestModule());
      tz.initializeTimeZones();
      tz.setLocalLocation(tz.getLocation('Europe/Berlin'));
      // Supress debug prints
      debugPrint = (message, {wrapWidth}) {};
    });

    setUp(() {
      reset(notificationsPlugin);
    });

    group('verifyScheduledEventNotifications', () {
      test('schedules missing notifications', () async {
        when(
          notificationsPlugin.pendingNotificationRequests(),
        ).thenAnswer(mockResponse(testPendingNotifications));
        await notifications.verifyScheduledEventNotifications(
          testSchedule,
          testEvents,
        );
        // Schedule missing
        verify(
          notificationsPlugin.zonedSchedule(
            id: 2,
            title: 'name',
            body: 'band2 plays at 21:00 on the stage!',
            scheduledDate: tz.TZDateTime.from(
              startDate.add(const Duration(minutes: 45)),
              tz.local,
            ),
            notificationDetails: argThat(
              NotificationDetailsMatcher(),
              named: 'notificationDetails',
            ),
            payload:
                '{"band":"band2","id":"event2",'
                '"hash":${event2.hashCode}}',
            androidScheduleMode: AndroidScheduleMode.alarmClock,
          ),
        );
        // Reschedule changed
        verify(
          notificationsPlugin.zonedSchedule(
            id: 4,
            title: 'name',
            body: 'band4 plays at 23:00 on the stage!',
            scheduledDate: tz.TZDateTime.from(
              startDate.add(const Duration(minutes: 165)),
              tz.local,
            ),
            notificationDetails: argThat(
              NotificationDetailsMatcher(),
              named: 'notificationDetails',
            ),
            payload:
                '{"band":"band4","id":"event4",'
                '"hash":${event4.hashCode}}',
            androidScheduleMode: AndroidScheduleMode.alarmClock,
          ),
        );
        // Do not schedule existing + obsolete
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: 0,
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: 1,
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: 3,
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: 5,
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
      });

      test('cancels unnecessary and rescheduled notifications', () async {
        when(
          notificationsPlugin.pendingNotificationRequests(),
        ).thenAnswer(mockResponse(testPendingNotifications));
        await notifications.verifyScheduledEventNotifications(
          testSchedule,
          testEvents,
        );
        verify(notificationsPlugin.cancel(id: 3, tag: null));
        verify(notificationsPlugin.cancel(id: 4, tag: null));
        verify(notificationsPlugin.cancel(id: 5, tag: null));
        verify(notificationsPlugin.cancel(id: 6, tag: null));
        verify(notificationsPlugin.cancel(id: 7, tag: null));
        verifyNever(notificationsPlugin.cancel(id: 1, tag: null));
        verifyNever(notificationsPlugin.cancel(id: 2, tag: null));
      });

      test('handles error retrieving pending notifications', () async {
        when(
          notificationsPlugin.pendingNotificationRequests(),
        ).thenAnswer(mockError());
        await notifications.verifyScheduledEventNotifications(
          testSchedule,
          testEvents,
        );
        verify(
          notificationsPlugin.zonedSchedule(
            id: 1,
            title: 'name',
            body: 'band1 plays at 20:00 on the stage!',
            scheduledDate: tz.TZDateTime.from(
              startDate.subtract(const Duration(minutes: 15)),
              tz.local,
            ),
            notificationDetails: argThat(
              NotificationDetailsMatcher(),
              named: 'notificationDetails',
            ),
            payload:
                '{"band":"band1","id":"event1",'
                '"hash":${event1.hashCode}}',
            androidScheduleMode: AndroidScheduleMode.alarmClock,
          ),
        );
        verify(
          notificationsPlugin.zonedSchedule(
            id: 2,
            title: 'name',
            body: 'band2 plays at 21:00 on the stage!',
            scheduledDate: tz.TZDateTime.from(
              startDate.add(const Duration(minutes: 45)),
              tz.local,
            ),
            notificationDetails: argThat(
              NotificationDetailsMatcher(),
              named: 'notificationDetails',
            ),
            payload:
                '{"band":"band2","id":"event2",'
                '"hash":${event2.hashCode}}',
            androidScheduleMode: AndroidScheduleMode.alarmClock,
          ),
        );
        verify(
          notificationsPlugin.zonedSchedule(
            id: 4,
            title: 'name',
            body: 'band4 plays at 23:00 on the stage!',
            scheduledDate: tz.TZDateTime.from(
              startDate.add(const Duration(minutes: 165)),
              tz.local,
            ),
            notificationDetails: argThat(
              NotificationDetailsMatcher(),
              named: 'notificationDetails',
            ),
            payload:
                '{"band":"band4","id":"event4",'
                '"hash":${event4.hashCode}}',
            androidScheduleMode: AndroidScheduleMode.alarmClock,
          ),
        );
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: 3,
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: 5,
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
        verifyNever(notificationsPlugin.cancel(id: anyNamed('id')));
      });

      test('does nothing if schedule is empty', () async {
        when(
          notificationsPlugin.pendingNotificationRequests(),
        ).thenAnswer(mockResponse([]));
        await notifications.verifyScheduledEventNotifications(
          MySchedule.empty(),
          testEvents,
        );
        verifyNever(notificationsPlugin.cancel(id: anyNamed('id')));
        verifyNever(
          notificationsPlugin.zonedSchedule(
            id: anyNamed('id'),
            title: anyNamed('title'),
            body: anyNamed('body'),
            scheduledDate: anyNamed('scheduledDate'),
            notificationDetails: anyNamed('notificationDetails'),
            androidScheduleMode: anyNamed('androidScheduleMode'),
          ),
        );
      });
    });
  });
}
