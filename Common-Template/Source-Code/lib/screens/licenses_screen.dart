import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/cc_license.dart';
import '../providers/learning_provider.dart';
import '../utilities/license_chooser_helper.dart';
import '../utilities/responsive_helper.dart';
import '../widgets/license_badge_chip.dart';
import '../widgets/license_card.dart';
import 'license_detail_screen.dart';

class LicensesScreen extends StatefulWidget {
  const LicensesScreen({super.key});

  @override
  State<LicensesScreen> createState() => _LicensesScreenState();
}

class _LicensesScreenState extends State<LicensesScreen> {
  bool _requireAttribution = true;
  bool _allowCommercial = true;
  bool _allowDerivatives = true;
  bool _requireShareAlike = false;

  final _titleController = TextEditingController(text: 'Open Civic Guide');
  final _authorController = TextEditingController(text: 'Your Name');
  final _sourceController = TextEditingController(text: 'https://example.org/work');

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _sourceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final licenses = context.watch<LearningProvider>().allLicenses;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final padding = ResponsiveHelper.pagePadding(context);

    final recommended = LicenseChooserHelper.recommendLicense(
      allLicenses: licenses,
      requireAttribution: _requireAttribution,
      allowCommercial: _allowCommercial,
      allowDerivatives: _allowDerivatives,
      requireShareAlike: _requireShareAlike,
    );

    final attribution = LicenseChooserHelper.buildAttribution(
      title: _titleController.text,
      author: _authorController.text,
      sourceUrl: _sourceController.text,
      license: recommended,
    );

    return DefaultTabController(
      length: 2,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: ResponsiveHelper.maxContentWidth),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(padding.left, 12, padding.right, 0),
                child: const TabBar(
                  tabs: [
                    Tab(icon: Icon(Icons.gavel_rounded), text: 'All CC Licenses'),
                    Tab(icon: Icon(Icons.tune_rounded), text: 'Chooser & TASL'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // Tab 1: Responsive CC License Explorer
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 900
                            ? 2
                            : 1;
                        if (columns == 1) {
                          return ListView.separated(
                            padding: padding,
                            itemCount: licenses.length,
                            separatorBuilder: (_, _) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final license = licenses[index];
                              return LicenseCard(
                                license: license,
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => LicenseDetailScreen(license: license),
                                  ),
                                ),
                              );
                            },
                          );
                        }
                        return GridView.builder(
                          padding: padding,
                          itemCount: licenses.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            mainAxisExtent: 205,
                          ),
                          itemBuilder: (context, index) {
                            final license = licenses[index];
                            return LicenseCard(
                              license: license,
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => LicenseDetailScreen(license: license),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    // Tab 2: Responsive License Chooser + TASL Builder
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 860;
                        final chooserCard = _buildChooserCard(theme, scheme);
                        final resultAndTasl = Column(
                          children: [
                            _buildRecommendedCard(context, theme, scheme, recommended),
                            const SizedBox(height: 14),
                            _buildTaslCard(context, theme, scheme, attribution),
                          ],
                        );

                        if (isWide) {
                          return SingleChildScrollView(
                            padding: padding,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: chooserCard),
                                const SizedBox(width: 16),
                                Expanded(child: resultAndTasl),
                              ],
                            ),
                          );
                        }

                        return ListView(
                          padding: padding,
                          children: [
                            chooserCard,
                            const SizedBox(height: 14),
                            resultAndTasl,
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChooserCard(ThemeData theme, ColorScheme scheme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.tune_rounded, color: scheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Interactive CC License Chooser',
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Toggle your sharing preferences to select the exact Creative Commons license.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Require Attribution (BY)'),
              subtitle: const Text('Off recommends CC0 Public Domain Dedication'),
              value: _requireAttribution,
              onChanged: (v) => setState(() => _requireAttribution = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Allow Commercial Use'),
              subtitle: const Text('Off adds the NonCommercial (NC) condition'),
              value: _allowCommercial,
              onChanged: _requireAttribution
                  ? (v) => setState(() => _allowCommercial = v)
                  : null,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Allow Adaptations / Remixes'),
              subtitle: const Text('Off adds NoDerivatives (ND)'),
              value: _allowDerivatives,
              onChanged: _requireAttribution
                  ? (v) => setState(() {
                        _allowDerivatives = v;
                        if (!v) _requireShareAlike = false;
                      })
                  : null,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Require ShareAlike (SA)'),
              subtitle: const Text('Remixes must be shared under the same license'),
              value: _requireShareAlike,
              onChanged: (_requireAttribution && _allowDerivatives)
                  ? (v) => setState(() => _requireShareAlike = v)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedCard(
    BuildContext context,
    ThemeData theme,
    ColorScheme scheme,
    CcLicense recommended,
  ) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      child: Card(
        key: ValueKey(recommended.id),
        color: scheme.primaryContainer.withValues(alpha: 0.55),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recommended: ${recommended.code}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                  Wrap(
                    spacing: 6,
                    children: recommended.elements
                        .map((e) => LicenseBadgeChip(label: e, highlighted: true))
                        .toList(),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(recommended.name, style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Text(recommended.tagline),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LicenseDetailScreen(license: recommended),
                  ),
                ),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: const Text('Inspect full license terms'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaslCard(
    BuildContext context,
    ThemeData theme,
    ColorScheme scheme,
    String attribution,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.format_quote_rounded, color: scheme.primary),
                const SizedBox(width: 8),
                Text(
                  'TASL Attribution Builder',
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _titleController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Title of Work'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _authorController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Author / Creator'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _sourceController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Source URL (optional)'),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: scheme.outline),
              ),
              child: SelectableText(
                attribution,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: attribution));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Attribution copied to clipboard'),
                  ),
                );
              },
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: const Text('Copy Attribution'),
            ),
          ],
        ),
      ),
    );
  }
}
