import 'package:delossantos_mobprog/widget/post_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        PostCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: 'I love Anastasya Feodorovna Tsaritsa. #AnastasyaFeodorovnaTsaritsa4Life',
          userImage: 'assets/images/jaz.png',
          postImage: 'assets/images/jaz.png',
        ),
        PostCard(
          userName: 'Arlecchino',
          postContent: '...',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/arle.png',
        ),
        PostCard(
          userName: 'Furina',
          postContent: 'Arlecchino scares me... 😨',
          userImage: 'assets/images/furina.jpg',
          postImage: 'assets/images/furinascared.jpg',
        ),
        PostCard(
          userName: 'Anastasya Feodorovna Tsaritsa',
          postContent: 'I think i have a stalker.',
          userImage: 'assets/images/anastasya.jpg',
        ),
        PostCard(
          userName: 'Danica',
          postContent: 'I dont like Vesna',
          userImage: 'assets/images/danica.jpg',
        ),
        PostCard(
          userName: 'Vesna',
          postContent: 'Why doesnt Danica like me D:',
          userImage: 'assets/images/vesna.jpg',
        ),
        PostCard(
          userName: 'Arlecchino',
          postContent: '@ House of the Hearth',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/house.jpg',
        ),
        PostCard(
          userName: 'Arlecchino',
          postContent: '@ Snezhnograd',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/snezhnograd.jpg',
        ),
        PostCard(
          userName: 'Arlecchino',
          postContent: '@ Mondstadt',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/mondstadt.png',
        ),
        PostCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: 'WHY IS ARLECCHINO EVERYWHERE?!',
          userImage: 'assets/images/jaz.jpg',
          postImage: 'assets/images/wow.jpg',
        ),
      ],
    );
  }
}