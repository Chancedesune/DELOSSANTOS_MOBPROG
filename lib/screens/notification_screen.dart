import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delossantos_mobprog/widget/custom_info.dart';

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
          CustomInfo(
            description: 'I am excited as well!',
            post: 'This person commented on your post',
            name: 'Tsaritsa',
            avatarImage: 'assets/images/anastasya.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'loved your photo.',
            post: 'This person commented on your post.',
            name: 'Vodyanitsa',
            avatarImage: 'assets/images/vodyanitsa.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'commented on your post.',
            post: 'Nice!',
            name: 'Vesna',
            avatarImage: 'assets/images/vesna.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'mentioned you in a comment.',
            post: '...',
            name: 'Danica',
            avatarImage: 'assets/images/danica.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'mentioned you in a comment.',
            post: 'You look so good!!!!!',
            name: 'Odette',
            avatarImage: 'assets/images/odette.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'shared your post.',
            post: 'Check this one out.',
            name: 'Alyosha',
            avatarImage: 'assets/images/alyosha.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'sent you a friend request.',
            post: 'You have a new friend request.',
            name: 'Anastasya Feodorovna Tsaritsa',
            avatarImage: 'assets/images/anastasya.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'reacted to your photo.',
            post: '❤️',
            name: 'Anastasya Feodorovna Tsaritsa',
            avatarImage: 'assets/images/anastasya.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'commented on your photo.',
            post: 'Miss you.',
            name: 'Arlecchino',
            avatarImage: 'assets/images/arle.png',
          ),
          const Divider(),

          CustomInfo(
            description: 'liked your comment.',
            post: 'Look so pretty.',
            name: 'Arlecchino',
            avatarImage: 'assets/images/arle.png',
          ),
          const Divider(),

          CustomInfo(
            description: 'mentioned you in a post.',
            post: '❤️',
            name: 'Danica',
            avatarImage: 'assets/images/danica.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'mentioned you in a post.',
            post: '❤️',
            name: 'James',
          ),
          const Divider(),

          CustomInfo(
            description: 'commented on your post.',
            post: 'Love u.',
            name: 'James',
          ),
          const Divider(),

          CustomInfo(
            description: 'shared a memory with you.',
            post: 'When was this taken?',
            name: 'Lumine',
            avatarImage: 'assets/images/lumine.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'reacted to your comment.',
            post: '😂',
            name: 'Vodyanitsa',
            avatarImage: 'assets/images/vodyanitsa.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'liked your photo.',
            post: 'Great picture!',
            name: 'Charlotte',
            avatarImage: 'assets/images/charlotte.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'sent you a friend request.',
            post: 'You have a new friend request.',
            name: 'Danica',
            avatarImage: 'assets/images/danica.jpg',
          ),
          const Divider(),

          CustomInfo(
            description: 'commented on your post.',
            post: 'Accept my friend request.',
            name: 'Danica',
            avatarImage: 'assets/images/danica.jpg',
          ),
          const Divider(),
        ],
      ),
    );
  }
}