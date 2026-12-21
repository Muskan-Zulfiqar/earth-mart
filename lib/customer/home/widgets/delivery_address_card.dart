import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Summarizes the active delivery address and estimated arrival time.
class DeliveryAddressCard extends StatelessWidget {
  const DeliveryAddressCard({
    super.key,
    required this.address,
    required this.city,
    required this.deliveryTime,
  });

  final String address;
  final String city;
  final String deliveryTime;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Card(
        margin: EdgeInsets.zero,
        color: AppColors.headerSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const _AddressPin(),
              const SizedBox(width: 10),
              Expanded(
                child: _AddressDetails(
                  address: address,
                  city: city,
                  theme: theme,
                ),
              ),
              const SizedBox(width: 8),
              _DeliveryTimePill(deliveryTime: deliveryTime),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows the address marker in a circular surface.
class _AddressPin extends StatelessWidget {
  const _AddressPin();

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: 19,
      backgroundColor: AppColors.addressPinSurface,
      child: Icon(Icons.location_on_outlined, color: AppColors.addressPin),
    );
  }
}

/// Presents the selected street and city with a disclosure indicator.
class _AddressDetails extends StatelessWidget {
  const _AddressDetails({
    required this.address,
    required this.city,
    required this.theme,
  });

  final String address;
  final String city;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                address,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
        Text(
          city,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Highlights the delivery estimate with a bolt icon.
class _DeliveryTimePill extends StatelessWidget {
  const _DeliveryTimePill({required this.deliveryTime});

  final String deliveryTime;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.deliveryTimeSurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bolt, size: 16, color: AppColors.deliveryTimeText),
            const SizedBox(width: 3),
            Text(
              deliveryTime,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.deliveryTimeText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
