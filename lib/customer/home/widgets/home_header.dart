import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Shows the home menu, brand, delivery location, notifications, and profile.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    this.location = 'Islamabad, Pakistan',
    this.hasUnreadNotifications = true,
  });

  final String location;
  final bool hasUnreadNotifications;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Open menu',
            constraints: const BoxConstraints.tightFor(width: 40, height: 40),
            padding: EdgeInsets.zero,
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          ),
          const SizedBox(width: 4),
          Image.asset(
            'assets/images/logo/earth_mart_logo.png',
            width: 34,
            height: 34,
            fit: BoxFit.contain,
            semanticLabel: 'Earth Mart',
          ),
          const SizedBox(width: 8),
          Expanded(child: _HeaderLocation(location: location)),
          _NotificationButton(hasUnreadNotifications: hasUnreadNotifications),
          const SizedBox(width: 4),
          const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.profileAvatar,
            child: Text(
              'M',
              style: TextStyle(
                color: AppColors.bannerText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Displays the selected delivery location and its compact controls.
class _HeaderLocation extends StatelessWidget {
  const _HeaderLocation({required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.headerSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
        child: Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 17,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, size: 17),
            const Icon(Icons.more_horiz, size: 17),
          ],
        ),
      ),
    );
  }
}

/// Shows notification access and an optional unread indicator.
class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.hasUnreadNotifications});

  final bool hasUnreadNotifications;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Notifications',
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      padding: EdgeInsets.zero,
      onPressed: () {},
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.notifications_none_outlined),
          if (hasUnreadNotifications)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.notificationDot,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
