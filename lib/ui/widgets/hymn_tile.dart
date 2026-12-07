import 'package:flutter/material.dart';
import '../../data/models/hymn_model.dart';

class HymnTile extends StatelessWidget {
  final Hymn hymn;
  final String? matchingSnippet;
  final bool isFavorite;
  final VoidCallback? onTap;

  const HymnTile({
    super.key,
    required this.hymn,
    this.matchingSnippet,
    this.isFavorite = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          hymn.number,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ),
      title: Text(
        hymn.title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              hymn.category,
              style: TextStyle(
                fontSize: 13,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            if (matchingSnippet != null) ...[
              const SizedBox(height: 2),
              Text(
                '« $matchingSnippet »',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ],
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isFavorite) ...[
            Icon(Icons.favorite, size: 18, color: colorScheme.primary),
            const SizedBox(width: 8),
          ],
          if (hymn.frenchEquivalent != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'H&L ${hymn.frenchEquivalent}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
