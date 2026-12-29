import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../providers/quiz_provider.dart';
import '../theme/app_colors.dart';
import '../utilities/responsive_helper.dart';
import '../widgets/animated_fade_slide.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quiz = context.watch<QuizProvider>();
    final learning = context.watch<LearningProvider>();
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final padding = ResponsiveHelper.pagePadding(context);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 880),
        child: ListView(
          padding: padding,
          children: [
            AnimatedFadeSlide(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Legal & Creative Commons Quiz',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Best score: ${learning.progress.bestQuizScore} • Quizzes completed: ${learning.progress.quizzesTaken}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: learning.categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = learning.categories[index];
                  return ChoiceChip(
                    label: Text(cat),
                    selected: quiz.selectedCategory == cat,
                    onSelected: (_) => quiz.startQuiz(category: cat),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOutCubic,
              child: quiz.isCompleted
                  ? _QuizResultCard(
                      key: const ValueKey('quiz_result'),
                      score: quiz.score,
                      total: quiz.questions.length,
                      onRestart: () => quiz.startQuiz(category: quiz.selectedCategory),
                    )
                  : _QuizQuestionCard(
                      key: ValueKey('q_${quiz.currentQuestion.id}_${quiz.currentIndex}'),
                      quiz: quiz,
                      onFinished: (score) => learning.recordQuizResult(score),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestionCard extends StatelessWidget {
  const _QuizQuestionCard({
    super.key,
    required this.quiz,
    required this.onFinished,
  });

  final QuizProvider quiz;
  final ValueChanged<int> onFinished;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final question = quiz.currentQuestion;
    final progress = (quiz.currentIndex + 1) / quiz.questions.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Question ${quiz.currentIndex + 1} of ${quiz.questions.length}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Score: ${quiz.score}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: progress, minHeight: 8),
            ),
            const SizedBox(height: 20),
            Text(
              question.question,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            for (int i = 0; i < question.options.length; i++) ...[
              _OptionTile(
                text: question.options[i],
                isAnswered: quiz.isAnswered,
                isSelected: quiz.selectedOptionIndex == i,
                isCorrect: question.correctIndex == i,
                onTap: () => quiz.selectOption(i),
              ),
              const SizedBox(height: 10),
            ],
            if (quiz.isAnswered) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quiz.selectedOptionIndex == question.correctIndex
                          ? 'Correct!'
                          : 'Not quite — here is why:',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: quiz.selectedOptionIndex == question.correctIndex
                            ? AppColors.success
                            : AppColors.danger,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(question.explanation),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: () {
                    final finished = quiz.nextQuestion();
                    if (finished) {
                      onFinished(quiz.score);
                    }
                  },
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(
                    quiz.currentIndex + 1 == quiz.questions.length
                        ? 'Finish Quiz'
                        : 'Next Question',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.text,
    required this.isAnswered,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  final String text;
  final bool isAnswered;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Color borderColor = scheme.outline;
    Color? fillColor;
    IconData? trailing;

    if (isAnswered) {
      if (isCorrect) {
        borderColor = AppColors.success;
        fillColor = AppColors.success.withValues(alpha: 0.10);
        trailing = Icons.check_circle_rounded;
      } else if (isSelected) {
        borderColor = AppColors.danger;
        fillColor = AppColors.danger.withValues(alpha: 0.10);
        trailing = Icons.cancel_rounded;
      }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: fillColor ?? scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: borderColor,
          width: isAnswered && (isCorrect || isSelected) ? 1.8 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: isAnswered ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Row(
              children: [
                Expanded(child: Text(text)),
                if (trailing != null)
                  Icon(
                    trailing,
                    color: isCorrect ? AppColors.success : AppColors.danger,
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizResultCard extends StatelessWidget {
  const _QuizResultCard({
    super.key,
    required this.score,
    required this.total,
    required this.onRestart,
  });

  final int score;
  final int total;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pct = total == 0 ? 0 : ((score / total) * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                pct >= 70 ? Icons.emoji_events_rounded : Icons.school_rounded,
                size: 48,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Quiz Complete!',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'You scored $score out of $total ($pct%)',
              style: theme.textTheme.titleMedium?.copyWith(
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onRestart,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Take Quiz Again'),
            ),
          ],
        ),
      ),
    );
  }
}
