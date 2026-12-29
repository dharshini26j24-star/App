import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../models/cc_license.dart';
import '../theme/app_colors.dart';
import '../utilities/license_chooser_helper.dart';
import '../utilities/responsive_helper.dart';
import '../widgets/license_badge_chip.dart';

class LicenseDetailScreen extends StatelessWidget {
  const LicenseDetailScreen({
    super.key,
    required this.license,
  });

  final CcLicense license;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final sampleCredit = LicenseChooserHelper.buildAttribution(
      title: 'Sample Work',
      author: 'Creator Name',
      sourceUrl: 'https://example.org',
      license: license,
    );

    return Scaffold(
      appBar: AppBar(title: Text(license.code)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: ResponsiveHelper.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          license.name,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          license.tagline,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: license.elements
                    .map((e) => LicenseBadgeChip(label: e, highlighted: true))
                    .toList(),
              ),
              const SizedBox(height: 16),
              Text(
                license.summary,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
              ),
              const SizedBox(height: 20),
              _RuleSectionCard(
                title: 'Permissions (What you CAN do)',
                icon: Icons.check_circle_outline,
                accent: AppColors.success,
                items: license.permissions,
              ),
              const SizedBox(height: 12),
              _RuleSectionCard(
                title: 'Conditions (What you MUST do)',
                icon: Icons.info_outline,
                accent: AppColors.info,
                items: license.conditions,
              ),
              const SizedBox(height: 12),
              _RuleSectionCard(
                title: 'Limitations (What you CANNOT do)',
                icon: Icons.warning_amber_rounded,
                accent: AppColors.warning,
                items: license.limitations,
              ),
              const SizedBox(height: 12),
              _RuleSectionCard(
                title: 'Ideal Use Cases',
                icon: Icons.stars_outlined,
                accent: scheme.primary,
                items: license.idealFor,
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sample TASL Attribution',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SelectableText(sampleCredit),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await Clipboard.setData(ClipboardData(text: sampleCredit));
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Sample attribution copied')),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 16),
                        label: const Text('Copy Sample'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RuleSectionCard extends StatelessWidget {
  const _RuleSectionCard({
    required this.title,
    required this.icon,
    required this.accent,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color accent;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accent, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: accent, fontWeight: FontWeight.bold)),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
