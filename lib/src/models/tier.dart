/// Common metallic tiers used by loyalty and ranking systems.
enum Tier {
  /// Entry tier.
  bronze,

  /// Second tier.
  silver,

  /// Third tier.
  gold,

  /// Fourth tier.
  platinum,

  /// Top tier.
  diamond;

  /// Capitalized English label, e.g. `Gold`.
  ///
  /// Pass a custom label to [TierBadge] for localization.
  String get label {
    switch (this) {
      case Tier.bronze:
        return 'Bronze';
      case Tier.silver:
        return 'Silver';
      case Tier.gold:
        return 'Gold';
      case Tier.platinum:
        return 'Platinum';
      case Tier.diamond:
        return 'Diamond';
    }
  }
}
