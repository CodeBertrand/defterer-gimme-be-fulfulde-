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
    final badgeStart = colorScheme.primary;
    final badgeEnd = Color.lerp(colorScheme.primary, Colors.black, 0.28)!;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      leading: Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [badgeStart, badgeEnd],
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: badgeStart.withValues(alpha: 0.25),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          hymn.number,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
      title: Text(
        hymn.title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 3),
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
      trailing: isFavorite
          ? Icon(Icons.favorite, size: 18, color: colorScheme.primary)
          : null,
    );
  }
}
