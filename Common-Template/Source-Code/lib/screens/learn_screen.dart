import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utilities/responsive_helper.dart';
import '../widgets/animated_fade_slide.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final learning = context.watch<LearningProvider>();
    final topics = learning.filteredTopics;
    final theme = Theme.of(context);
    final padding = ResponsiveHelper.pagePadding(context);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: ResponsiveHelper.maxContentWidth),
        child: Padding(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedFadeSlide(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Legal Awareness Library',
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Plain-English guides to copyright, Creative Commons, and digital rights.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: learning.setSearchQuery,
                      decoration: const InputDecoration(
                        hintText: 'Search legal topics, fair use, TASL...',
                        prefixIcon: Icon(Icons.search_rounded),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  FilterChip(
                    label: const Text('Saved'),
                    selected: learning.bookmarkedOnly,
                    avatar: Icon(
                      learning.bookmarkedOnly
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 18,
                    ),
                    onSelected: (_) => learning.toggleBookmarkedOnly(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: learning.categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = learning.categories[index];
                    final selected = learning.selectedCategory == category;
                    return ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      onSelected: (_) => learning.setCategory(category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: topics.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 52,
                              color: theme.colorScheme.primary.withValues(alpha: 0.45),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'No matching legal modules found.',
                              style: theme.textTheme.titleSmall,
                            ),
                          ],
                        ),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 920
                              ? 3
                              : (constraints.maxWidth >= 600 ? 2 : 1);
                          if (columns == 1) {
                            return ListView.separated(
                              itemCount: topics.length,
                              separatorBuilder: (_, _) => const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final topic = topics[index];
                                return TopicCard(
                                  topic: topic,
                                  isCompleted: learning.isCompleted(topic.id),
                                  isBookmarked: learning.isBookmarked(topic.id),
                                  onToggleBookmark: () =>
                                      learning.toggleTopicBookmarked(topic.id),
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => TopicDetailScreen(topic: topic),
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                          return GridView.builder(
                            itemCount: topics.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              mainAxisExtent: 215,
                            ),
                            itemBuilder: (context, index) {
                              final topic = topics[index];
                              return TopicCard(
                                topic: topic,
                                isCompleted: learning.isCompleted(topic.id),
                                isBookmarked: learning.isBookmarked(topic.id),
                                onToggleBookmark: () =>
                                    learning.toggleTopicBookmarked(topic.id),
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => TopicDetailScreen(topic: topic),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
