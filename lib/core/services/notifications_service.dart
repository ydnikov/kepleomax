import 'dart:async';
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_callkit_incoming/entities/call_event.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kepleomax/core/app.dart';
import 'package:kepleomax/core/app_constants.dart';
import 'package:kepleomax/core/di/initialize_dependencies.dart';
import 'package:kepleomax/core/flavor.dart';
import 'package:kepleomax/core/logger.dart';
import 'package:kepleomax/core/models/chat.dart';
import 'package:kepleomax/core/models/user.dart';
import 'package:kepleomax/core/network/common/user_dto.dart';
import 'package:kepleomax/core/services/calls_notifications_service.dart';
import 'package:kepleomax/core/services/calls_service.dart';
import 'package:kepleomax/features/chats/chats_screen_navigator.dart';

class NotificationService {
  NotificationService._privateConstructor();

  static final NotificationService instance =
      NotificationService._privateConstructor();

  final _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();

  Future<void> setupFlutterNotifications() async {
    const androidChannel = AndroidNotificationChannel(
      'high_importance_channel',
      'Base notifications channel',
      importance: Importance.high,
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _localNotifications.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: _handleAppOpened,
    );
  }

  /// will work in any environment except for testing
  Future<void> init() async {
    if (flavor.isTesting) return;

    await _messaging.requestPermission();

    await setupFlutterNotifications();

    FirebaseMessaging.onMessage.listen(handleNotification);

    FirebaseMessaging.onBackgroundMessage(onBackgroundMessage);
  }

  bool _wasAppLaunchNotificationProcessed = false;

  Future<void> checkBackgroundNotifications() async {
    if (_wasAppLaunchNotificationProcessed) return;

    final notificationAppLaunchDetails = await _localNotifications
        .getNotificationAppLaunchDetails();

    if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
      if (notificationAppLaunchDetails!.notificationResponse != null) {
        _wasAppLaunchNotificationProcessed = true;

        _handleAppOpened(notificationAppLaunchDetails.notificationResponse!);
      }
    }
  }

  int _openedChatId = -1;

  void blockNotificationsFromChat(int chatId) {
    _openedChatId = chatId;
  }

  void enableAllNotifications() {
    _openedChatId = -1;
  }

  Future<void> closeNotifications(int chatId, {int? toMessageId}) async {
    final activeNotifications = await _localNotifications.getActiveNotifications();

    final chatIdStr = chatId.toString();

    for (final notif in activeNotifications) {
      final id = notif.id;
      final chatId = notif.tag;

      if (id == null || chatId == null) continue;

      print(
        'KlmLog close notification chatId: $chatId, id: $id; excepted: chatId: $chatIdStr, toMessageId: $toMessageId',
      );
      if (chatId == chatIdStr && (toMessageId == null || id <= toMessageId)) {
        _localNotifications.cancel(id, tag: chatId).onError((e, st) {
          logger.w('Failed to cancel notification', error: e, stackTrace: st);
        }).ignore();
      }
    }
  }

  Future<void> closeAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  Future<void> handleNotification(RemoteMessage message) async {
    // TODO came up with something
    // final userProvider = UserProvider(prefs: await SharedPreferences.getInstance());
    // final user = await userProvider.getSavedUser();
    // if (user == null) return;

    final List<int> messagesIds = message.data['ids'] == null
        ? []
        : (jsonDecode(message.data['ids'] as String) as List<dynamic>)
              .map<int>((id) => id as int)
              .toList();

    /// check type
    final type = message.data['type'] as String?;
    print('KlmLog newNotification type: $type');
    if (type == null) return;

    switch (type) {
      case 'new':
      case 'new_missed_call':
        {
          if (type == 'new_missed_call') {
            await CallsNotificationsService.instance.endCall(
              message.data['call_id'] as String,
              byCurrentUser: false,
            );
          }

          /// check chat_id
          final chatId = message.data['chat_id'] as String?;
          if (chatId == null) return;
          if (_openedChatId != -1 && chatId == _openedChatId.toString()) return;

          final otherUser = message.data['other_user'] == null
              ? UserDto.empty()
              : UserDto.fromJson(
                  jsonDecode(message.data['other_user'] as String)
                      as Map<String, dynamic>,
                );

          await _localNotifications.show(
            messagesIds[0],
            message.data['title'] as String,
            message.data['body'] as String,
            NotificationDetails(
              android: AndroidNotificationDetails(
                'high_importance_channel',
                'Base notifications channel',
                importance: Importance.max,
                priority: Priority.max,
                icon: '@drawable/icon_transparent',
                tag: chatId,
              ),
              iOS: DarwinNotificationDetails(threadIdentifier: chatId),
            ),
            payload: jsonEncode({
              'chat_id': int.parse(chatId),
              'other_user': otherUser.toJson(),
            }),
          );
          break;
        }

      case 'cancel':
        {
          final chatId = message.data['chat_id'] as String;
          for (final id in messagesIds) {
            unawaited(_localNotifications.cancel(id, tag: chatId));
          }
          break;
        }

      case 'incoming_call':
        final sentAt = int.parse(message.data['sent_at'] as String);

        if (DateTime.now().millisecondsSinceEpoch - sentAt >=
            AppConstants.callingTimeout.inMilliseconds) {
          break;
        }

        final callId = message.data['id'] as String;
        final activeCall = await CallsService.instance.getActiveCall();
        if (activeCall != null && activeCall['id'] != callId) {
          await FlutterCallkitIncoming.endCall(activeCall['id'] as String);
        }

        await CallsNotificationsService.instance.showIncomingCall(
          id: callId,
          otherUser: UserDto.fromJson(
            jsonDecode(message.data['other_user'] as String) as Map<String, dynamic>,
          ),
          startedAt: DateTime.fromMillisecondsSinceEpoch(sentAt),
        );
        break;

      case 'stop_all_calls_on_this_device':
        print('KlmLog stop_call_on_this_device');

        /// TODO will it work and not trigger background handler?
        await FlutterCallkitIncoming.endAllCalls();
        // await CallsNotificationsService.instance.endCall(
        //   message.data['call_id'] as String,
        //   byCurrentUser: false,
        // );
        break;
    }
  }

  void _handleAppOpened(NotificationResponse response) {
    if (response.payload == null) return;

    try {
      final payload = jsonDecode(response.payload!) as Map<String, dynamic>;
      final chatId = payload['chat_id'] as int;
      final otherUser = UserDto.fromJson(
        payload['other_user'] as Map<String, dynamic>,
      );

      mainNavigatorGlobalKey.currentState!.push(
        ChatPage(chat: Chat.emptyWithId(chatId), otherUser: User.fromDto(otherUser)),
      );
    } catch (e, st) {
      logger.e(e, stackTrace: st);
    }
  }
}

@pragma('vm:entry-point')
Future<void> onBackgroundMessage(RemoteMessage message) async {
  // print('KlmLog onBackgroundMessage, type: ${message.data['type']}');

  await Firebase.initializeApp();
  await NotificationService.instance.handleNotification(message);

  if (message.data['type'] == 'incoming_call') {
    Future(() async {
      /// ONLY IF ISOLATE IN THE BACKGROUND - elementAt(0) will be Event.actionCallIncoming
      final event = await FlutterCallkitIncoming.onEvent
          .skipWhile((event) => event?.event == Event.actionCallIncoming)
          .first
          .timeout(AppConstants.callingTimeout);

      print('KlmLog secondEvent: ${event?.event}');
      if (event?.event == Event.actionCallDecline) {
        await sendDeclineApiCall(event!.body['extra']['id'] as String);
      }
    }).ignore();
  }
}

@pragma('vm:entry-point')
Future<void> sendDeclineApiCall(String callId) async {
  final dp = await initializeDependencies(
    onlySteps: [
      DiStep.storages,
      DiStep.localDataSources,
      DiStep.dio,
      DiStep.tokenProvider,
      DiStep.authApis,
      DiStep.auth,
      DiStep.apis,
    ],
  );
  print('KlnLog declineCall from background');
  await dp.callsApi.endCall(id: callId, fcmToken: null); // TODO null is right?
}
