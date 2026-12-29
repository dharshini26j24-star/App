import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../theme/app_colors.dart';
import '../utilities/constants.dart';
import '../utilities/responsive_helper.dart';
import '../widgets/animated_fade_slide.dart';
import '../widgets/progress_summary_card.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigateTab,
  });

  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final learning = context.watch<LearningProvider>();
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final featuredTopics = learning.allTopics.take(4).toList();
    final spotlightTopic = learning.allTopics.first;
    final padding = ResponsiveHelper.pagePadding(context);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: ResponsiveHelper.maxContentWidth),
        child: ListView(
          padding: padding,
          children: [
            AnimatedFadeSlide(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      AppConstants.appTagline,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Understand your rights. Share with clarity.',
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Explore copyright essentials, compare Creative Commons licenses, and build legally sound attributions.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            AnimatedFadeSlide(
              duration: const Duration(milliseconds: 420),
              child: ProgressSummaryCard(
                progress: learning.progress,
                totalTopics: learning.allTopics.length,
                completionRatio: learning.completionRatio,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Quick Tools',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 820
                    ? 3
                    : (constraints.maxWidth >= 540 ? 2 : 1);
                final cards = [
                  _QuickActionCard(
                    icon: Icons.auto_awesome_rounded,
                    title: 'License Chooser',
                    subtitle: 'Find the right CC license & build TASL credit',
                    color: AppColors.primary,
                    onTap: () => onNavigateTab(2),
                  ),
                  _QuickActionCard(
                    icon: Icons.menu_book_rounded,
                    title: 'Legal Modules',
                    subtitle: '${learning.allTopics.length} plain-English copyright guides',
                    color: AppColors.accent,
                    onTap: () => onNavigateTab(1),
                  ),
                  _QuickActionCard(
                    icon: Icons.quiz_rounded,
                    title: 'Knowledge Quiz',
                    subtitle: 'Test your CC & copyright instincts',
                    color: AppColors.primaryDark,
                    onTap: () => onNavigateTab(3),
                  ),
                ];

                if (columns == 3) {
                  return Row(
                    children: [
                      for (int i = 0; i < cards.length; i++) ...[
                        Expanded(child: cards[i]),
                        if (i < cards.length - 1) const SizedBox(width: 14),
                      ],
                    ],
                  );
                }
                if (columns == 2) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: cards[0]),
                          const SizedBox(width: 14),
                          Expanded(child: cards[1]),
                        ],
                      ),
                      const SizedBox(height: 12),
                      cards[2],
                    ],
                  );
                }
                return Column(
                  children: [
                    for (int i = 0; i < cards.length; i++) ...[
                      cards[i],
                      if (i < cards.length - 1) const SizedBox(height: 12),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.lightbulb_rounded, color: scheme.primary, size: 20),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Myth vs. Fact Spotlight',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.danger.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'MYTH: ${spotlightTopic.mythVsFact.myth}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.danger,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'FACT: ${spotlightTopic.mythVsFact.fact}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 26),
            Row(
              children: [
                Text(
                  'Featured Learning Modules',
                  style: theme.textTheme.titleMedium,
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => onNavigateTab(1),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: const Text('View all'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 700 ? 2 : 1;
                if (columns == 1) {
                  return Column(
                    children: [
                      for (final topic in featuredTopics) ...[
                        TopicCard(
                          topic: topic,
                          isCompleted: learning.isCompleted(topic.id),
                          isBookmarked: learning.isBookmarked(topic.id),
                          onToggleBookmark: () => learning.toggleTopicBookmarked(topic.id),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TopicDetailScreen(topic: topic),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  );
                }

                final rows = <Widget>[];
                for (int i = 0; i < featuredTopics.length; i += 2) {
                  final first = featuredTopics[i];
                  final second = i + 1 < featuredTopics.length ? featuredTopics[i + 1] : null;
                  rows.add(
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TopicCard(
                              topic: first,
                              isCompleted: learning.isCompleted(first.id),
                              isBookmarked: learning.isBookmarked(first.id),
                              onToggleBookmark: () => learning.toggleTopicBookmarked(first.id),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => TopicDetailScreen(topic: first),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: second != null
                                ? TopicCard(
                                    topic: second,
                                    isCompleted: learning.isCompleted(second.id),
                                    isBookmarked: learning.isBookmarked(second.id),
                                    onToggleBookmark: () =>
                                        learning.toggleTopicBookmarked(second.id),
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => TopicDetailScreen(topic: second),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return Column(children: rows);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InteractiveBlueCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
