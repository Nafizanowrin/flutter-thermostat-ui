import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ModeActionsRow extends StatelessWidget {
  const ModeActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;

    // Each card width:
    // - on small phones it becomes ~32% of screen + scroll
    // - on bigger phones it fits without scroll
    final cardWidth = (w * 0.34).clamp(132.0, 170.0);

    return SizedBox(
      height: 64,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            _ModeActionCard(
              width: cardWidth,
              svgPath: 'assets/icons/home.svg',
              title: "Auto Mode",
              subtitle: "Geofencing",
              iconColor: const Color(0xFF4EA3FF),
              textColor: const Color(0xFF4EA3FF),
            ),
            const SizedBox(width: 10),
            _ModeActionCard(
              width: cardWidth,
              svgPath: 'assets/icons/heat.svg',
              title: "Turn off",
              subtitle: "All rooms",
              iconColor: Colors.white,
              textColor: Colors.white,
            ),
            const SizedBox(width: 10),
            _ModeActionCard(
              width: cardWidth,
              svgPath: 'assets/icons/rocket.svg',
              title: "Boost",
              subtitle: "All rooms",
              iconColor: const Color(0xFFFFB020),
              textColor: const Color(0xFFFFB020),
            ),
            const SizedBox(width: 2),
          ],
        ),
      ),
    );
  }
}

class _ModeActionCard extends StatelessWidget {
  final double width;
  final String svgPath;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color textColor;

  const _ModeActionCard({
    required this.width,
    required this.svgPath,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _SafeSvgIcon(path: svgPath, color: iconColor),
            const SizedBox(width: 8),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1, 
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.05,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1, 
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.0,
                      color: textColor.withAlpha(160),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SafeSvgIcon extends StatelessWidget {
  final String path;
  final Color color;

  const _SafeSvgIcon({required this.path, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22,
      height: 22,
      child: SvgPicture.asset(
        path,
        fit: BoxFit.contain,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        placeholderBuilder: (_) => const SizedBox(width: 22, height: 22),
      ),
    );
  }
}
