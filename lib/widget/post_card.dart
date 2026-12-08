import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delossantos_mobprog/constant.dart';
import 'package:delossantos_mobprog/widget/custom_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:delossantos_mobprog/widget/post_image.dart';
import 'package:delossantos_mobprog/widget/user_avatar.dart';
import 'package:delossantos_mobprog/widget/post_action.dart'; 
import 'package:delossantos_mobprog/screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String? userImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.userImage,
    this.postImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  int numOfLikes = 0;
  bool isLiked = false;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      numOfLikes += isLiked ? 1 : -1;
    });
  }

  void openPostDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: 'Just now',
          numOfLikes: numOfLikes,
          imageUrl: widget.postImage ?? '',
          profileImageUrl: widget.userImage ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: openPostDetails,
              child: Row(
                children: [
                  UserAvatar(imagePath: widget.userImage),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: 'Just now',
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            InkWell(
              onTap: openPostDetails,
              child: CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            if (widget.postImage != null)
              InkWell(
                onTap: openPostDetails,
                child: PostImage(imagePath: widget.postImage!),
              ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PostAction(
                  icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: numOfLikes.toString(),
                  color: isLiked ? fbPrimary : fbDarkPrimary,
                  onPressed: toggleLike,
                ),
                PostAction(
                  icon: Icons.comment,
                  label: 'Comment',
                  color: fbDarkPrimary,
                  onPressed: () {},
                ),
                PostAction(
                  icon: Icons.share,
                  label: 'Share',
                  color: fbDarkPrimary,
                  onPressed: () {},
                ),
              ],
            ),

            Row(
              children: [
                UserAvatar(imagePath: widget.userImage),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10.w),
                    alignment: Alignment.centerLeft,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}