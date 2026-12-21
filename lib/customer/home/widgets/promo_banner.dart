import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

part 'promo_banner_content.dart';

/// Reusable seasonal promotion banner with a product photo and offer code.
class PromoBanner extends StatelessWidget {
  const PromoBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.promoCode,
    required this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String promoCode;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          height: 216,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.bannerStart, AppColors.bannerEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final photoDiameter = (constraints.maxWidth * 0.46)
                  .clamp(88.0, 184.0)
                  .toDouble();
              final photoLeft = constraints.maxWidth - photoDiameter * 0.82;
              final textWidth = (photoLeft - 36)
                  .clamp(0.0, constraints.maxWidth)
                  .toDouble();

              return Stack(
                children: [
                  _BannerPhoto(imageAsset: imageAsset, diameter: photoDiameter),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: textWidth,
                        child: _BannerContent(
                          title: title,
                          subtitle: subtitle,
                          promoCode: promoCode,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Positions the circular image so the card edge crops part of it.
class _BannerPhoto extends StatelessWidget {
  const _BannerPhoto({required this.imageAsset, required this.diameter});

  final String imageAsset;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: (216 - diameter) / 2,
      right: -diameter * 0.18,
      child: ClipOval(
        child: Image.asset(
          imageAsset,
          width: diameter,
          height: diameter,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
