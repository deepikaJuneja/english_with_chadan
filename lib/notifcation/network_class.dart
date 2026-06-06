import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'network_services.dart';
class NotificationClass extends StatefulWidget {
  const NotificationClass({super.key});

  @override
  State<NotificationClass> createState() => _NotificationClassState();
}

class _NotificationClassState extends State<NotificationClass> {

  NotificationService notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    notificationService.initalizationMethod();
    // notificationService.token().then((value){
    //   print("device token :  $value");
    // });
    notificationService.allUsers() ;
    notificationService.firebaseNotification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
            FlutterLocalNotificationsPlugin();
            flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()!.requestNotificationsPermission();

          },
          child: Text("Send Notification"),
        ),
      ),
    );
  }
}

 