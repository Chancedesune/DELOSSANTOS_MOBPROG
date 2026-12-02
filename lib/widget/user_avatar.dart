import 'package:material_ui/material_ui.dart';

class UserAvatar extends StatelessWidget {
  final String? imagePath;

  const UserAvatar({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    final path = imagePath?.trim() ?? '';

    ImageProvider? imageProvider;

    if (path.startsWith('http://') || path.startsWith('https://')) {
      imageProvider = NetworkImage(path);
    } else if (path.isNotEmpty) {
      imageProvider = AssetImage(path);
    }

    return CircleAvatar(
      radius: 20,
      backgroundColor: Colors.grey[300],
      backgroundImage: imageProvider,
      child: imageProvider == null
          ? const Icon(Icons.person, color: Colors.white)
          : null,
      onBackgroundImageError: imageProvider is NetworkImage
          ? (exception, stackTrace) {}
          : null,
    );
  }
}
