import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delossantos_mobprog/constant.dart';
import 'package:delossantos_mobprog/widget/custom_text.dart';
import 'package:delossantos_mobprog/widget/post_image.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int numOfLikes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    numOfLikes = widget.numOfLikes;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      numOfLikes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.userName),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (widget.imageUrl.isNotEmpty)
                PostImage(imagePath: widget.imageUrl),

              SizedBox(height: ScreenUtil().setHeight(20)),

              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  children: [
                    widget.profileImageUrl.isEmpty
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage: AssetImage(
                              widget.profileImageUrl,
                            ),
                          ),

                    SizedBox(width: ScreenUtil().setWidth(10)),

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
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.more_horiz,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(15)),

              Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.black,
                ),
              ),

              Divider(),

              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: toggleLike,
                      icon: Icon(
                        isLiked
                            ? Icons.thumb_up
                            : Icons.thumb_up_alt_outlined,
                        color: isLiked ? fbPrimary : fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: numOfLikes == 0
                            ? 'Like'
                            : numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: isLiked ? fbPrimary : fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment_outlined,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share_outlined,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}