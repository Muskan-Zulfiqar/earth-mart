part of 'promo_banner.dart';

/// Lays out the seasonal tag, offer copy, and promo actions.
class _BannerContent extends StatelessWidget {
  const _BannerContent({
    required this.title,
    required this.subtitle,
    required this.promoCode,
  });

  final String title;
  final String subtitle;
  final String promoCode;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SeasonalTag(),
        const SizedBox(height: 8),
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: textTheme.titleLarge?.copyWith(
            color: AppColors.bannerText,
            fontWeight: FontWeight.w800,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodySmall?.copyWith(color: AppColors.bannerSubtitle),
        ),
        const SizedBox(height: 10),
        _PromoActions(promoCode: promoCode),
      ],
    );
  }
}

/// Shows the translucent seasonal label.
class _SeasonalTag extends StatelessWidget {
  const _SeasonalTag();

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      alignment: Alignment.centerLeft,
      fit: BoxFit.scaleDown,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.bannerChipBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.eco_outlined,
                size: 14,
                color: AppColors.bannerText,
              ),
              const SizedBox(width: 5),
              Text(
                'Seasonal Special',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.bannerText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows the promo code and its call-to-action button.
class _PromoActions extends StatelessWidget {
  const _PromoActions({required this.promoCode});

  final String promoCode;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      alignment: Alignment.centerLeft,
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.bannerChipBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
              child: Text(
                promoCode,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.bannerPromoText,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.bannerButton,
              foregroundColor: AppColors.bannerText,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              minimumSize: const Size(0, 40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Shop Now'),
          ),
        ],
      ),
    );
  }
}
