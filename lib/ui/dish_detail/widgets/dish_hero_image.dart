import 'package:cached_network_image/cached_network_image.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class DishHeroImage extends StatelessWidget {
  final String imageUrl;

  const DishHeroImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;

    return AspectRatio(
      aspectRatio: 4 / 3,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        placeholder: (context, url) => Container(
          color: appColor.background,
          child: Center(
            child: CircularProgressIndicator(color: appColor.primary),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: appColor.background,
          child: Icon(
            Icons.restaurant,
            color: appColor.primary,
            size: 64,
          ),
        ),
      ),
    );
  }
}
