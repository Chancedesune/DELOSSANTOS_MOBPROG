import 'package:delossantos_mobprog/widget/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        NewsfeedCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: 'I love Anastasya Feodorovna Tsaritsa. #AnastasyaFeodorovnaTsaritsa4Life',
          userImage: 'assets/images/jaz.png',
          postImage: 'assets/images/jaz.png',
        ),
        NewsfeedCard(
          userName: 'Arlecchino',
          postContent: '...',
          userImage: 'assets/images/arle.png',
          postImage: 'assets/images/arle.png',
        ),
        NewsfeedCard(
          userName: 'Furina',
          postContent: 'Arlecchino scares me... 😨',
          userImage: 'assets/images/furina.jpg',
          postImage: 'assets/images/furinascared.jpg',
        ),
        NewsfeedCard(
          userName: 'Anastasya Feodorovna Tsaritsa',
          postContent: 'I think i have a stalker.',
        ),
        NewsfeedCard(
          userName: 'Danica',
          postContent: 'I dont like Vesna',
        ),
        NewsfeedCard(
          userName: 'Vesna',
          postContent: 'Why doesnt Danica like me D:',
        ),
        NewsfeedCard(
          userName: 'Arlecchino',
          postContent: '@ House of the Hearth',
        ),
        NewsfeedCard(
          userName: 'Arlecchino',
          postContent: '@ Snezhnograd',
        ),
        NewsfeedCard(
          userName: 'Arlecchino',
          postContent: '@ Mondstadt',
        ),
        NewsfeedCard(
          userName: 'Ma. Jazmine A. Delos Santos',
          postContent: 'WHY IS ARLECCHINO EVERYWHERE?!',
        ),
      ],
    );
  }
}