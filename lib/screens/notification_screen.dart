
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delossantos_mobprog/widget/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: [
          NotificationWidget(
            description: 'I am excited as well!',
            post: 'This person commented on your post',
            name: 'Tsaritsa',
          ),
          const Divider(),

          NotificationWidget(
            description: 'loved your photo.',
            post: 'This person commented on your post.',
            name: 'Vodyanitsa',
          ),
          const Divider(),

          NotificationWidget(
            description: 'commented on your post.',
            post: 'Nice!',
            name: 'Vesna',
          ),
          const Divider(),

          NotificationWidget(
            description: 'mentioned you in a comment.',
            post: '...',
            name: 'Danica',
          ),
          const Divider(),

          NotificationWidget(
            description: 'mentioned you in a comment.',
            post: 'You look so good!!!!!',
            name: 'Odette',
          ),
          const Divider(),

          NotificationWidget(
            description: 'shared your post.',
            post: 'Check this one out.',
            name: 'Alyosha',
          ),
          const Divider(),

          NotificationWidget(
            description: 'sent you a friend request.',
            post: 'You have a new friend request.',
            name: 'Anastasya Feodorovna Tsaritsa',
          ),
          const Divider(),

          NotificationWidget(
            description: 'reacted to your photo.',
            post: '❤️',
            name: 'Anastasya Feodorovna Tsaritsa',
          ),
          const Divider(),

          NotificationWidget(
            description: 'commented on your photo.',
            post: 'Miss you.',
            name: 'Arlecchino',
          ),
          const Divider(),

          NotificationWidget(
            description: 'liked your comment.',
            post: 'Look so pretty.',
            name: 'Arlecchino',
          ),
          const Divider(),

          NotificationWidget(
            description: 'mentioned you in a post.',
            post: '❤️',
            name: 'Danica',
          ),
          const Divider(),

          NotificationWidget(
            description: 'mentioned you in a post.',
            post: '❤️',
            name: 'James',
          ),
          const Divider(),

          NotificationWidget(
            description: 'commented on your post.',
            post: 'Love u.',
            name: 'James',
          ),
          const Divider(),

          NotificationWidget(
            description: 'shared a memory with you.',
            post: 'When was this taken?',
            name: 'Lumine',
          ),
          const Divider(),

          NotificationWidget(
            description: 'reacted to your comment.',
            post: '😂',
            name: 'Vodyanitsa',
          ),
          const Divider(),

          NotificationWidget(
            description: 'liked your photo.',
            post: 'Great picture!',
            name: 'Charlotte',
          ),
          const Divider(),

          NotificationWidget(
            description: 'sent you a friend request.',
            post: 'You have a new friend request.',
            name: 'Danica',
          ),
          const Divider(),

          NotificationWidget(
            description: 'commented on your post.',
            post: 'Accept my friend request.',
            name: 'Danica',
          ),
          const Divider(),
        ],
      ),
    );
  }
}