import 'package:material_ui/material_ui.dart';

class LicenseBadgeChip extends StatelessWidget {
  const LicenseBadgeChip({
    super.key,
    required this.label,
    this.highlighted = false,
  });

  final String label;
  final bool highlighted;

  IconData _iconFor(String code) {
    switch (code) {
      case 'BY':
        return Icons.person_outline;
      case 'SA':
        return Icons.sync;
      case 'NC':
        return Icons.money_off_csred_outlined;
      case 'ND':
        return Icons.block_outlined;
      case 'CC0':
        return Icons.public;
      default:
        return Icons.gavel_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = highlighted
        ? scheme.primaryContainer
        : scheme.surfaceContainerHighest.withValues(alpha: 0.7);
    final fg = highlighted ? scheme.onPrimaryContainer : scheme.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_iconFor(label), size: 14, color: fg),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: fg,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
