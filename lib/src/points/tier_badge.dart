import 'package:flutter/material.dart';

import '../models/tier.dart';

/// A metallic badge for a loyalty [Tier].
class TierBadge extends StatelessWidget {
  /// Creates a tier badge.
  const TierBadge({
    super.key,
    required this.tier,
    this.size = 72,
    this.label,
    this.showLabel = true,
    this.icon,
  });

  /// Which tier to render.
  final Tier tier;

  /// Badge diameter.
  final double size;

  /// Label under the badge. Defaults to [Tier.label]. Replace for
  /// localization.
  final String? label;

  /// Whether to render the label.
  final bool showLabel;

  /// Center icon. Defaults to a laurel for most tiers and a gem for
  /// [Tier.diamond].
  final IconData? icon;

  static const Map<Tier, List<Color>> _gradients = {
    Tier.bronze: [Color(0xFFD7A778), Color(0xFF8D6E63)],
    Tier.silver: [Color(0xFFECEFF1), Color(0xFF90A4AE)],
    Tier.gold: [Color(0xFFFFE082), Color(0xFFFFA000)],
    Tier.platinum: [Color(0xFFE0F7FA), Color(0xFF4DD0E1)],
    Tier.diamond: [Color(0xFFB3E5FC), Color(0xFF7C4DFF)],
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _gradients[tier]!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.last.withValues(alpha: 0.45),
                blurRadius: size * 0.12,
                offset: Offset(0, size * 0.05),
              ),
            ],
          ),
          child: Icon(
            icon ??
                (tier == Tier.diamond
                    ? Icons.diamond
                    : Icons.workspace_premium),
            color: Colors.white,
            size: size * 0.5,
          ),
        ),
        if (showLabel) ...[
          const SizedBox(height: 6),
          Text(
            label ?? tier.label,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Color.lerp(colors.last, Colors.black, 0.3),
            ),
          ),
        ],
      ],
    );
  }
}
