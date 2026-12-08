import 'package:material_ui/material_ui.dart';

class PostImage extends StatelessWidget {
  final String imagePath;

  const PostImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    final path = imagePath.trim();

    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    final isNetworkImage =
        path.startsWith('http://') || path.startsWith('https://');

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: isNetworkImage
          ? Image.network(
              path,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Text('Image unavailable'));
              },
            )
          : Image.asset(
              path,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Text('Image unavailable'));
              },
            ),
    );
  }
}