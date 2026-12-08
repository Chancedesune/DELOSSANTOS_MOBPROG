import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delossantos_mobprog/constant.dart';
import 'package:delossantos_mobprog/widget/custom_text.dart';
import 'package:delossantos_mobprog/widget/custom_button.dart';
import 'package:delossantos_mobprog/widget/custom_info.dart';
import 'package:delossantos_mobprog/widget/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/seven archons.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: const AssetImage('assets/images/arle.png'),
                        ),
                        Positioned(
                          bottom: 0,  
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Ma. Jazmine A. Delos Santos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '6.7k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '420k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {

                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {

                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text:'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: 'I love Anastasya Feodorovna Tsaritsa. #AnastasyaFeodorovnaTsaritsa4Life',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/jaz.png',
        ),
        PostCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: 'I also love father. #Father4Life',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/arlecchino.jpg',
        ),
        PostCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: ':(',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/furinascared.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Bio',
          post: 'TSARITSA NUMBER #1',
          description: 'Shared with Public',
        ),
        CustomInfo(
          name: 'Senior High School',
          post: 'St. Matthew College',
          description: 'Studied at St. Matthew College',
        ),
        CustomInfo(
          name: 'Elementary and Junior High School',
          post: 'Gain Christian Academy of Montalban Inc.',
          description: 'Studied at Gain Christian Academy of Montalban Inc.',
        ),
        CustomInfo(
          name: 'Birthday',
          post: 'December 6, 2005',
          description: 'Born on December 6, 2005',
        ),
      ],
    );
  }

  Widget _photos() {
    return CustomScrollView(
      primary: false,
      shrinkWrap: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverGrid.count(
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            crossAxisCount: 2,
            children: <Widget>[
              Image.asset(
                'assets/images/furina.jpg',
                fit: BoxFit.cover,
              ),
              Image.asset(
                'assets/images/arle.png',
                fit: BoxFit.cover,
              ),
              Image.asset(
                'assets/images/furinascared.jpg',
                fit: BoxFit.cover,
              ),
              Image.asset(
                'assets/images/arlecchino.jpg',
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ],
    );
  }
}