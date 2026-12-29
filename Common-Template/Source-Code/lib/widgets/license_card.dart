import 'package:material_ui/material_ui.dart';
import '../models/cc_license.dart';
import '../theme/app_colors.dart';
import 'animated_fade_slide.dart';
import 'license_badge_chip.dart';

class LicenseCard extends StatelessWidget {
  const LicenseCard({
    super.key,
    required this.license,
    required this.onTap,
  });

  final CcLicense license;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InteractiveBlueCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  license.code,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: scheme.primary,
                  ),
                ),
              ),
              const Spacer(),
              Wrap(
                spacing: 6,
                children: license.elements
                    .map((e) => LicenseBadgeChip(label: e, highlighted: true))
                    .toList(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            license.name,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            license.tagline,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _PermissionPill(
                label: license.allowsCommercial ? 'Commercial OK' : 'Non-Commercial',
                allowed: license.allowsCommercial,
              ),
              _PermissionPill(
                label: license.allowsDerivatives ? 'Remixes OK' : 'No Derivatives',
                allowed: license.allowsDerivatives,
              ),
              if (license.requiresShareAlike)
                const _PermissionPill(
                  label: 'ShareAlike',
                  allowed: true,
                  neutral: true,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PermissionPill extends StatelessWidget {
  const _PermissionPill({
    required this.label,
    required this.allowed,
    this.neutral = false,
  });

  final String label;
  final bool allowed;
  final bool neutral;

  @override
  Widget build(BuildContext context) {
    final color = neutral
        ? AppColors.info
        : (allowed ? AppColors.success : AppColors.warning);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            neutral
                ? Icons.sync_rounded
                : (allowed ? Icons.check_circle_outline_rounded : Icons.do_not_disturb_alt_rounded),
            size: 13,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
