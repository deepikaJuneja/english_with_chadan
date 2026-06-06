import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  var notification = FlutterLocalNotificationsPlugin();
  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  void allUsers () async{
    await FirebaseMessaging.instance.subscribeToTopic('all_users');
  }

  void firebaseNotification(){
    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      showNotification(message);
    });
  }


  void initalizationMethod() {
    var initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings("bar_in_pool"),
      iOS: DarwinInitializationSettings(),
    );

    notification.initialize(settings: initializationSettings);
  }


  void showNotification(RemoteMessage message) {
    var notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails("text", "Text Name"),
    );

    notification.show(
      id: 1,
      title:  message.notification!.title ,
      body:   message.notification!.body ,
      notificationDetails: notificationDetails,
    );
  }
}
