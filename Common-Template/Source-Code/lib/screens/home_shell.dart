import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../providers/theme_provider.dart';
import '../theme/app_colors.dart';
import '../utilities/constants.dart';
import '../utilities/responsive_helper.dart';
import 'dashboard_screen.dart';
import 'learn_screen.dart';
import 'licenses_screen.dart';
import 'quiz_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  void _navigateToTab(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isDesktop = ResponsiveHelper.isDesktop(context);
    final themeProvider = context.watch<ThemeProvider>();
    final learning = context.watch<LearningProvider>();
    final scheme = Theme.of(context).colorScheme;

    final screens = [
      DashboardScreen(
        key: const ValueKey('tab_dashboard'),
        onNavigateTab: _navigateToTab,
      ),
      const LearnScreen(key: ValueKey('tab_learn')),
      const LicensesScreen(key: ValueKey('tab_licenses')),
      const QuizScreen(key: ValueKey('tab_quiz')),
    ];

    const destinations = [
      (icon: Icons.home_outlined, selected: Icons.home_rounded, label: 'Home'),
      (icon: Icons.menu_book_outlined, selected: Icons.menu_book_rounded, label: 'Learn'),
      (icon: Icons.gavel_outlined, selected: Icons.gavel_rounded, label: 'CC Licenses'),
      (icon: Icons.quiz_outlined, selected: Icons.quiz_rounded, label: 'Quiz'),
    ];

    return Scaffold(
      appBar: AppBar(
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: scheme.outline),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.accent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.balance_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(AppConstants.appName),
                if (!isMobile)
                  Text(
                    AppConstants.appTagline,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          if (!isMobile)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bolt_rounded, size: 16, color: scheme.primary),
                  const SizedBox(width: 4),
                  Text(
                    '${learning.progress.xp} XP',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton.filledTonal(
              tooltip: themeProvider.isDark ? 'Switch to light theme' : 'Switch to dark theme',
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: Icon(
                  themeProvider.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  key: ValueKey(themeProvider.isDark),
                ),
              ),
              onPressed: themeProvider.toggleTheme,
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          if (!isMobile)
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _navigateToTab,
              extended: isDesktop,
              minWidth: 76,
              minExtendedWidth: 215,
              labelType: isDesktop
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              leading: isDesktop
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Container(
                        width: 180,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.workspace_premium_rounded,
                                color: scheme.primary, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                learning.progress.rankTitle,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onPrimaryContainer,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox(height: 8),
              destinations: destinations
                  .map(
                    (d) => NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selected),
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
          if (!isMobile) const VerticalDivider(width: 1, thickness: 1),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              child: screens[_selectedIndex],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMobile
          ? NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _navigateToTab,
              destinations: destinations
                  .map(
                    (d) => NavigationDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selected),
                      label: d.label,
                    ),
                  )
                  .toList(),
            )
          : null,
    );
  }
}
